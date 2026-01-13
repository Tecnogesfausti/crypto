// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @title FaustiCoin - Token educativo para gamificación en clase
/// @notice Owner = profesor, solo él puede dar puntos o ajustar recompensas
contract FaustiCoin is ERC20, Ownable {

    uint256 public rewardTask;
    uint256 public rewardExam;

    /// @notice Constructor inicializa token y recompensas
    /// @param _initialTaskReward Cantidad inicial de puntos por tarea
    /// @param _initialExamReward Cantidad inicial de puntos por examen
constructor(
    uint256 _initialTaskReward, 
    uint256 _initialExamReward, 
    address _owner
) ERC20("FaustiCoin", "FAUSTI") Ownable(_owner) {
    rewardTask = _initialTaskReward;
    rewardExam = _initialExamReward;

    // Mint inicial al owner
    _mint(_owner, 1000 * 10 ** decimals());
}

    /// @notice Recompensa manual a un alumno
    function reward(address student, uint256 amount) external onlyOwner {
        _mint(student, amount);
    }

    /// @notice Quita puntos a un alumno
    function punish(address student, uint256 amount) external onlyOwner {
        _burn(student, amount);
    }

    /// @notice Cambia los valores de recompensas
    function setRewards(uint256 task, uint256 exam) external onlyOwner {
        rewardTask = task;
        rewardExam = exam;
    }

    /// @notice Recompensa automática usando rewardTask
    function rewardTaskPoints(address student) external onlyOwner {
        _mint(student, rewardTask);
    }

    /// @notice Recompensa automática usando rewardExam
    function rewardExamPoints(address student) external onlyOwner {
        _mint(student, rewardExam);
    }
}
