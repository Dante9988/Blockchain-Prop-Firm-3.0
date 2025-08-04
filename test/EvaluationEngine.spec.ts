import { expect } from 'chai';
import { artifacts, ethers, network } from 'hardhat';
import TokenInterface from '../tools/abi/erc20.json';
import { Token, EvaluationEngine, Token__factory, EvaluationEngine__factory, AccountBalance, AccountBalance__factory } from '../typechain-types';
import { BigNumber } from 'ethers';
import { days } from '@nomicfoundation/hardhat-network-helpers/dist/src/helpers/time/duration';

const tokens = (n: number, decimals: number = 18) => {
  return ethers.utils.parseUnits(n.toString(), decimals);
} 

interface Challenge {
  startTime: BigNumber;
  duration: BigNumber;
  profitTarget: BigNumber;
  maxDrawdown: BigNumber;
  cumulativePnl: BigNumber;
  currentBalance: BigNumber;
  initialBalance: BigNumber;
  active: boolean;
  passed: boolean;
}

describe('EvaluationEngine', () => {
  let owner: any;
  let token_factory: Token__factory;
  let token: Token;
  let baseToken_factory: Token__factory;
  let baseToken: Token;
  let accountBalance_factory: AccountBalance__factory;
  let accountBalance: AccountBalance;
  let evaluationEngine_factory: EvaluationEngine__factory;
  let evaluationEngine: EvaluationEngine;

  beforeEach(async () => {
    [owner] = await ethers.getSigners();
    token_factory = await ethers.getContractFactory('Token');
    token = await token_factory.connect(owner).deploy('USDC', 'USDC');
    baseToken_factory = await ethers.getContractFactory('Token');
    baseToken = await baseToken_factory.connect(owner).deploy('USDT', 'USDT');
    accountBalance_factory = await ethers.getContractFactory('AccountBalance');
    accountBalance = await accountBalance_factory.connect(owner).deploy();
    evaluationEngine_factory = await ethers.getContractFactory('EvaluationEngine');
    evaluationEngine = await evaluationEngine_factory.connect(owner).deploy(token.address, tokens(10), accountBalance.address, baseToken.address);
  });

  it('should start a challenge', async () => {
    await token.connect(owner).mint(owner.address, tokens(20));
    await token.connect(owner).approve(evaluationEngine.address, tokens(20)); // Approve full amount
    await evaluationEngine.connect(owner).startChallenge();
    const challenge: Challenge = await evaluationEngine.challenges(owner.address);

    console.log('Challenge active:', challenge.active);
    console.log('Owner balance:', ethers.utils.formatUnits(await token.balanceOf(owner.address), 18));
    console.log('Contract balance:', ethers.utils.formatUnits(await token.balanceOf(evaluationEngine.address), 18));
    
    // Owner starts with 0 tokens + 20 minted - 10 paid = 10 tokens
    expect(await token.balanceOf(owner.address)).to.be.equal(tokens(10)); 
    expect(await token.balanceOf(evaluationEngine.address)).to.be.equal(tokens(10)); 
    expect(challenge.startTime).to.be.equal(await ethers.provider.getBlock('latest').then(block => block.timestamp));
    expect(challenge.duration).to.be.equal(30 * days(1));
    expect(challenge.profitTarget).to.be.equal(tokens(5000));
    expect(challenge.maxDrawdown).to.be.equal(tokens(4000));
    expect(challenge.cumulativePnl).to.be.equal(tokens(0));
    expect(challenge.currentBalance).to.be.equal(tokens(100000));
    expect(challenge.initialBalance).to.be.equal(tokens(100000));
    expect(challenge.active).to.be.equal(true);
    expect(challenge.passed).to.be.equal(false);
  });

  it('should fail a challenge', async () => {
    
  });
})
