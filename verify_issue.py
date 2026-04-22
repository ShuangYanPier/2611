import subprocess
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from libraries.SystemSecurityLibrary import SystemSecurityLibrary
from libraries.NetworkSecurityLibrary import NetworkSecurityLibrary

print("=" * 60)
print("测试验证：关键字库的检测逻辑")
print("=" * 60)

# 测试系统安全库
print("\n--- 测试 SystemSecurityLibrary ---")
sys_lib = SystemSecurityLibrary()

# 测试 SEC-001
print("\n执行 check_system_patch_update_status:")
result1 = sys_lib.check_system_patch_update_status()
print(f"  测试状态: {result1['status']}")
print(f"  详细信息: {result1['details']}")
print(f"  发现问题: {result1['findings']}")
print(f"  风险等级: {result1['risk_level']}")

# 测试 SEC-002
print("\n执行 check_windows_firewall_configuration:")
result2 = sys_lib.check_windows_firewall_configuration()
print(f"  测试状态: {result2['status']}")
print(f"  详细信息: {result2['details']}")

# 测试网络安全库
print("\n--- 测试 NetworkSecurityLibrary ---")
net_lib = NetworkSecurityLibrary()

# 测试 SEC-003
print("\n执行 check_open_ports_and_services:")
result3 = net_lib.check_open_ports_and_services()
print(f"  测试状态: {result3['status']}")
print(f"  详细信息: {result3['details']}")
print(f"  发现问题: {result3['findings']}")

# 测试 SEC-005
print("\n执行 check_smb_file_share_security:")
result5 = net_lib.check_smb_file_share_security()
print(f"  测试状态: {result5['status']}")
print(f"  详细信息: {result5['details']}")
print(f"  发现问题: {result5['findings']}")

print("\n" + "=" * 60)
print("结论分析:")
print("=" * 60)

all_results = [result1, result2, result3, result5]
for r in all_results:
    if r['status'] == 'Fail':
        print(f"  [问题] {r['case_name']}: {r['findings']}")
    else:
        print(f"  [通过] {r['case_name']}")

print("\n关键问题:")
print("  1. Python关键字库的检测逻辑是正确的，能够发现问题")
print("  2. 问题在于：RobotFramework测试用例没有断言")
print("  3. 关键字返回的status='Fail'没有被RobotFramework识别为失败")
print("  4. RobotFramework只有在关键字抛出异常时才会标记测试为Fail")
