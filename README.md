# Prop Firm 3.0 - Smart Contract Platform

A decentralized prop trading platform built on Ethereum that allows traders to participate in evaluation challenges and earn funded accounts based on their trading performance.

## 🚀 Features

- **Evaluation Challenges**: 30-day trading challenges with profit targets and drawdown limits
- **Dual Payment**: Support for both ETH and ERC20 token payments
- **Real-time PnL Tracking**: Automated profit/loss monitoring from perpetual trading platforms
- **Funded Account Creation**: Automatic funded account generation for successful challengers
- **High-Frequency Trading Support**: Optimized for real-time trading updates

## 📋 Prerequisites

- Node.js (v16 or higher)
- Yarn package manager
- Hardhat development environment
- MetaMask or similar wallet

## 🛠️ Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd prop-firm-mvp
```

2. **Install dependencies**
```bash
yarn install
```

3. **Compile contracts**
```bash
npx hardhat compile
```

4. **Generate TypeChain types**
```bash
npx hardhat typechain
```

## 🧪 Testing

Run the test suite:
```bash
npx hardhat test
```

Run tests with gas reporting:
```bash
REPORT_GAS=true npx hardhat test
```

## 📜 Smart Contracts

### EvaluationEngine.sol
The main contract that manages trading challenges:

- **startChallenge()**: Initiates a new 30-day evaluation challenge
- **updatePnL()**: Updates user's profit/loss (called by backend)
- **Challenge Structure**: Tracks start time, duration, profit targets, drawdown limits

### Token.sol
Custom ERC20 token with whitelist functionality:

- **Minting**: Controlled minting for challenge participants
- **Whitelist**: Access control for token operations
- **Burn Functions**: Token burning capabilities

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │   Backend       │    │   Smart         │
│   (React)       │◄──►│   (Node.js)     │◄──►│   Contracts     │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                              │
                              ▼
                       ┌─────────────────┐
                       │   Perpetual     │
                       │   Platforms     │
                       │   (GMX, dYdX)   │
                       └─────────────────┘
```

## 🔄 Challenge Flow

1. **User Registration**: Pay entry fee (ETH or tokens)
2. **Challenge Start**: Receive simulated $100k trading balance
3. **Trading Period**: 30 days to meet profit target ($5k)
4. **PnL Tracking**: Real-time monitoring via backend
5. **Success/Failure**: Automatic challenge completion
6. **Funded Account**: Creation for successful traders

## ⚙️ Configuration

### Challenge Parameters
- **Duration**: 30 days
- **Profit Target**: $5,000 (5% return)
- **Max Drawdown**: $4,000 (4% loss limit)
- **Daily Drawdown**: $2,000 (2% daily loss limit)
- **Initial Balance**: $100,000 simulated funds

### Payment Options
- **ETH**: Direct ETH payment
- **ERC20 Tokens**: Token-based payment system

## 🚀 Deployment

### Local Development
```bash
npx hardhat node
npx hardhat run scripts/deploy.js --network localhost
```

### Testnet Deployment
```bash
npx hardhat run scripts/deploy.js --network sepolia
```

## 🔧 Backend Integration

The platform requires a backend service for:
- **Real-time PnL calculation** from perpetual platforms
- **Price feed integration** (Uniswap V3, Chainlink, TradingView)
- **Automated challenge monitoring** via cron jobs
- **WebSocket connections** for high-frequency updates

## 📊 Monitoring

- **Challenge Status**: Active, passed, or failed
- **PnL Tracking**: Real-time profit/loss updates
- **Balance Monitoring**: Current vs. initial balance
- **Time Remaining**: Challenge duration tracking

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

---

**Built with ❤️ using Hardhat, Solidity, and React**
