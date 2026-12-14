Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274734;
	b=UYHq1tM6Iox4ehV1wMV6C/w1Fag3+F8ZA2eAHOiFTx8/Z9OLmbrKyCEx6dA5XG+coHmR
	 bxf211v40XRq50tYRrupsnoQqxKkKjRm1CEjZTY9umokIeJ8rLYwz7Xp0hWPruAJQiZfK
	 R9jATVCuKlnF9v2Fc4B9rgal62Oth3ffiCHZ6/Rcp3IYo4CuUlmnKbDJQtDbMeGv+850j
	 ZsorrewXcU7epA/J6KlYa/Jp5bMIagz2enR3jwaoU0TSouqGve0yg8Qb5ugl2HIQdWzkC
	 omtgjDNqvec0Ay0UnnO0uzjxypcmaplanaCM+vmY0NmTkEvLy6QO/QXw+Gv58sECykw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274734;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qXFDL127jFucNgPWFugLz1mVZX/doCX5ujtuYqsOltY=;
	b=pYnfIHIpJVROlikDRfOZIKKz8p7sETFNJbn2Zqs3kP/yWX2xZIqYBKrGI/JGTZNVqdKo
	 0o9nmxm5iaDFZrP4iOkwnGm8rgkHaQpMtaiRchbbWAeB9M74qHdXyq1H4JVcX8IKyHF6k
	 yFsEqPO3ANg6tMvNjHTPot136mNSPG6AYqe1anZzqSffN0muff/W7OAHgbstMwU7D9lx4
	 dFSe41reO8meziYDDX1EfxBU5vFqhlK2KLv3+AM9GS3xuEp8z7Jj5PcMqSxjz07RZ4jzz
	 XJNgvZXQd6FQdRMn9axp4htfLqkRYVDhsipeWxxJUgATbtzrfSefx8Z2GBl/BiERiFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z7rWYLrV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.14
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010014.outbound.protection.outlook.com [52.101.56.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612E1606A324;
	Mon, 14 Dec 2026 18:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612E1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z7rWYLrV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ARLv/ock4rilbojFGK1+WwCWzYG8UledaQiKQ0xk6ZMTE82LWadlCfXimoCoIzudi0az4EhXTQwF/1qsgh2I7dKleBeCuBkwLKkVbXTzwDPpv9bZT5YOWV1GZ1qOJifXxFKwmzAK0UlOr4wK9tKoR1e007oaeVOueoUg6fDS/rAnmGTXmF/J/YQmDu0EqI/6bSiqcLYDrRaa7sWSrq08h0L9DpHmqUOozipLmVP0r8Uf2WXGxTjl5N0efHd5lCUpJVIS9s0qwaM0aMJWqyoEX6xrA+4BRnQ6Wzly3W88naowv4NVdEvFnj/untIJRMsG9z+neF6cBtpMEzqLGbS85g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qXFDL127jFucNgPWFugLz1mVZX/doCX5ujtuYqsOltY=;
 b=QbEQkvo2YWCBQ/j1JXZfhR7JzigE2fIc/OKfJNgRE8JzxxAoixot/lYcdgWY5Xc1fo+OiY1MZMWb9zsmkyclhI9AKnIaVwgyy6dBhTgUvCGNELkk+S1rq2+8dEMhpFma74Tx4pNZCnf0QmTkb9AEwKo5aTQBSs1HzLlnryHNt8kzsSuQT99yZZYZmJIGXZ6OKOcaqy0oFfRmQnRJarMNKYOr+F3+LRpGKB7Yu37s7TQD+/FPHV7yoRY5vxkY7tk+YmGZksGtXmUphNBnYqa8XGinG6Vix9IkBm9tTnV09WcF/czT7MV1oyijxNV+jNo0FTEb3gswfevGe17TB73dTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qXFDL127jFucNgPWFugLz1mVZX/doCX5ujtuYqsOltY=;
 b=Z7rWYLrV1vMSkhwP2Jmg56dB9pvR1vR+wmgEk7d9tjE8XLzYFCox4+IzZNW+/DcMZF28uo9kP+xeONFOWFCkuKVdv8iV6djkLllC5RY9YRKleDBc8y8PtAb1jvmN3lqUOW4nyoQqf57F9mzHWOvo00tsNS4Zq5DY6ZNmHnvTXFvPZgMS/JcnkAUmEE2jLD+Fb9YLxxjS0E4iGUZ8Hsl7DodaRtwvK+zNSm89CjLBEUJ6NbgcPsvOsjDVEEDqzx6TzJtT0dbCYdM+mt/VNye+ZMVjMk4Isyw+8rtr70MjmXgaS6cWrdIN1rn6h+UlN8ojoQWyU5TMBEIAb9e5MZOmjA==
Received: from CH8P220CA0020.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:25d::36)
 by LV9PR12MB9832.namprd12.prod.outlook.com (2603:10b6:408:2f3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 18:58:48 +0000
Received: from BN1PEPF00018548.namprd05.prod.outlook.com
 (2603:10b6:610:25d:cafe::7c) by CH8P220CA0020.outlook.office365.com
 (2603:10b6:610:25d::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 18:58:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN1PEPF00018548.mail.protection.outlook.com (10.167.248.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:58:47 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:18 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:17 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 14
 Dec 2026 10:58:14 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next 1/4] net/mlx5: SD, track the eth binding and adev per device
Date: Mon, 14 Dec 2026 20:57:35 +0200
Message-ID: <20261214185738.523873-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261214185738.523873-1-tariqt@nvidia.com>
References: <20261214185738.523873-1-tariqt@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018548:EE_|LV9PR12MB9832:EE_
X-MS-Office365-Filtering-Correlation-Id: 009de82c-b56e-4c57-c6b9-08df5a1448d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|22082099003|18002099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5X9P8z+VFIfjC1YOfz+f5SbIH2nEavYitlYNMeqhnf5TMV0KUdLdB9X0Y/JupwI4wn11pQiX87rIguD0q+MOQ5u+YKy0ZIFUfO9sDtg7YryzwO4AtOyS/VMkxY/+iWoZZ+pH6bUoxlqiFMXowd15HsPlDfaiWbWJDrVJhTNNhJH7L7cgIQbeYVy068G/SV7AOGYrCLo9Br3rXl5oP2xAK2aonPcPZ90fRMUr7fb0M4KiMNNwjki1W6SBB0HWM5BLjHgAthYgpotLw9/C1/6vxAMyTwBGSPcd7s7ACSWUxo/LqqSEl1TIShgnI+xFKLRfVFzv1d7MqM67KP3bRN6W/wYqbVBPAk37I2ebBFR91f6H/0Og2ck2gsDpGWAGX0kmkurIwdOMNDCI/F2Ig1Rr2kPFej4+I8FXA/j/7nyyAuZB8qtPcv2fi7Sik2Of4qLr2jgWXFZaIaloJTUmJ5nhQPImP+LFhcsHzowgYSSHUHy0sg0V7Dc3+oJ9YnfWRuja8+W0TpSnBprysz4SlJ66bX7ZGEgByZekzoxwJ3glHSnhG8LiDFNqnMmobSHJo8f/encZZa3xfp2QQcSsYDlTUpJK7eZg/lgRmladGxB1+MjTv0uVhtMPS6kwV1nvnW7cjPxdiupcWtk4pEGXi2fXLOgywZ5wa14e0CvJZ2vcGXmAjtcz6CQf3Worriznepabad0GUZ91YtMOztzjMc8vuw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ucCjObqei8Io8+3eNKaWPSCjy0RRs/CZaez6mssAo0SdmywqPsVToVeUZEXs++z/qIWB2gT2zJHXsVFejDpEk6OwgU/iPVN4MHM4vB7NQ9gsv1B1oNc18onyTKzQ/WOuprSfzJM3Mgg/SkAAYR0KeAfUaLcQ13Ti8W5Y2t0mYCajYOejmDdy6AnvnEPPXAEE2C/pdd8Qfxu5F+5KGvxpz8LmmJ2ixMTO5DVtLnhbGCfnpx0rt0kp55hubt3cJzZRKtQ+A9AM/Ul452wYScScfEjngp6HNV1mr+Kd3YMsNi6rWUUmabqTt5FclB9nxG06r4CKSBOB5KkgBmrEe1c7NBI3YtqPSNJSu1V4CiXeFZwuEwVopDlkLcXslJA3H//jj/eKv7PmGn1YdEr9xoPBJ0qP2c6V1BSApwXnCQ+ue63CKrT9UOzqxSMW3WDwdiPk
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:58:47.5632
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 009de82c-b56e-4c57-c6b9-08df5a1448d2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF00018548.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9832

From: Shay Drory <shayd@nvidia.com>

mlx5_sd_get_adev() decides whether mlx5e probe creates the combined
netdev and whether mlx5e remove destroys it from the SD devcom
readiness. That is correct only because mlx5e probe and remove are what
register and unregister the SD devcom, so "ready" means "every member's
eth is bound".

Following patch will init SD from mlx5_load(), where readiness no longer
says anything about eth. Track eth binding explicitly per device and
have mlx5_sd_get_adev() require every member to be bound.

mlx5_sd_get_adev() also redirects a secondary to the primary's eth
auxiliary device through primary->priv.adev[idx]. That slot is set only
when auxiliary_device_add() returns. A secondary probing at the same
time, e.g. with async probe, can find the group ready while the
primary's slot is still NULL.

Record the eth adev together with eth_bound, under the SD devcom, and
have mlx5_sd_get_adev() take the primary's from there. The group is
ready only once the primary is bound, so the primary's adev is always
set by then.

Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/en_main.c | 13 +++-
 .../net/ethernet/mellanox/mlx5/core/lib/sd.c  | 78 +++++++++++++++----
 .../net/ethernet/mellanox/mlx5/core/lib/sd.h  |  5 +-
 3 files changed, 76 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 8be881065959..213f15d28532 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6939,8 +6939,9 @@ static int mlx5e_resume(struct auxiliary_device *adev)
 	err = mlx5_sd_init(mdev);
 	if (err)
 		return err;
+	mlx5_sd_eth_bind(mdev, adev);
 
-	actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
+	actual_adev = mlx5_sd_get_adev(mdev, adev);
 	if (actual_adev) {
 		err = _mlx5e_resume(actual_adev);
 		mlx5_sd_put_adev(actual_adev, adev);
@@ -6979,10 +6980,11 @@ static int mlx5e_suspend(struct auxiliary_device *adev, pm_message_t state)
 	struct auxiliary_device *actual_adev;
 	int err = 0;
 
-	actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
+	actual_adev = mlx5_sd_get_adev(mdev, adev);
 	if (actual_adev)
 		err = _mlx5e_suspend(actual_adev, false);
 
+	mlx5_sd_eth_unbind(mdev);
 	mlx5_sd_cleanup(mdev);
 	if (actual_adev)
 		mlx5_sd_put_adev(actual_adev, adev);
@@ -7081,8 +7083,9 @@ static int mlx5e_probe(struct auxiliary_device *adev,
 	err = mlx5_sd_init(mdev);
 	if (err)
 		return err;
+	mlx5_sd_eth_bind(mdev, adev);
 
-	actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
+	actual_adev = mlx5_sd_get_adev(mdev, adev);
 	if (actual_adev) {
 		err = _mlx5e_probe(actual_adev);
 		if (err)
@@ -7092,6 +7095,7 @@ static int mlx5e_probe(struct auxiliary_device *adev,
 	return 0;
 
 sd_cleanup:
+	mlx5_sd_eth_unbind(mdev);
 	mlx5_sd_cleanup(mdev);
 	if (actual_adev)
 		mlx5_sd_put_adev(actual_adev, adev);
@@ -7142,10 +7146,11 @@ static void mlx5e_remove(struct auxiliary_device *adev)
 	struct mlx5_core_dev *mdev = edev->mdev;
 	struct auxiliary_device *actual_adev;
 
-	actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
+	actual_adev = mlx5_sd_get_adev(mdev, adev);
 	if (actual_adev)
 		_mlx5e_remove(actual_adev);
 
+	mlx5_sd_eth_unbind(mdev);
 	mlx5_sd_cleanup(mdev);
 	if (actual_adev)
 		mlx5_sd_put_adev(actual_adev, adev);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
index f843efbca660..39cd0777adb1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
@@ -25,6 +25,8 @@ struct mlx5_sd {
 	u8 state;
 	bool primary;
 	bool fw_silents_secondaries;
+	bool eth_bound;
+	struct auxiliary_device *eth_adev;
 	union {
 		struct { /* primary */
 			struct mlx5_core_dev *secondaries[MLX5_SD_MAX_GROUP_SZ - 1];
@@ -919,48 +921,96 @@ void mlx5_sd_cleanup(struct mlx5_core_dev *dev)
 	sd_cleanup(dev);
 }
 
+static bool mlx5_sd_eth_ready(struct mlx5_core_dev *dev)
+{
+	struct mlx5_sd *sd = mlx5_get_sd(dev);
+	struct mlx5_core_dev *primary, *pos;
+	int i;
+
+	mlx5_devcom_comp_assert_locked(sd->devcom);
+	primary = mlx5_sd_get_primary(dev);
+	if (!primary)
+		return false;
+
+	mlx5_sd_for_each_dev(i, primary, pos) {
+		if (!mlx5_get_sd(pos)->eth_bound)
+			return false;
+	}
+	return true;
+}
+
+void mlx5_sd_eth_bind(struct mlx5_core_dev *dev, struct auxiliary_device *adev)
+{
+	struct mlx5_sd *sd = mlx5_get_sd(dev);
+
+	if (!sd)
+		return;
+
+	mlx5_devcom_comp_lock(sd->devcom);
+	sd->eth_adev = adev;
+	sd->eth_bound = true;
+	mlx5_devcom_comp_unlock(sd->devcom);
+}
+
+void mlx5_sd_eth_unbind(struct mlx5_core_dev *dev)
+{
+	struct mlx5_sd *sd = mlx5_get_sd(dev);
+
+	if (!sd)
+		return;
+
+	mlx5_devcom_comp_lock(sd->devcom);
+	sd->eth_bound = false;
+	sd->eth_adev = NULL;
+	mlx5_devcom_comp_unlock(sd->devcom);
+}
+
 /* Lock order:
  *   primary:   actual_adev_lock -> SD devcom comp lock
- *   secondary: SD devcom comp lock -> (drop) -> actual_adev_lock
- * The two locks are never held together, so no ABBA.
+ *   secondary: SD devcom comp lock -> (drop) -> actual_adev_lock ->
+ *              SD devcom comp lock
+ * SD devcom is never held while taking actual_adev_lock, so no ABBA.
  */
 struct auxiliary_device *mlx5_sd_get_adev(struct mlx5_core_dev *dev,
-					  struct auxiliary_device *adev,
-					  int idx)
+					  struct auxiliary_device *adev)
 {
 	struct mlx5_sd *sd = mlx5_get_sd(dev);
+	struct auxiliary_device *primary_adev;
 	struct mlx5_core_dev *primary;
-	struct mlx5_adev *primary_adev;
+	bool ready;
 
 	if (!sd)
 		return adev;
 
 	mlx5_devcom_comp_lock(sd->devcom);
-	if (!mlx5_devcom_comp_is_ready(sd->devcom)) {
+	if (!mlx5_sd_eth_ready(dev)) {
 		mlx5_devcom_comp_unlock(sd->devcom);
 		return NULL;
 	}
 
 	primary = mlx5_sd_get_primary(dev);
-	if (!primary || dev == primary) {
+	if (dev == primary) {
 		mlx5_devcom_comp_unlock(sd->devcom);
 		return adev;
 	}
 
-	primary_adev = primary->priv.adev[idx];
-	get_device(&primary_adev->adev.dev);
+	primary_adev = mlx5_get_sd(primary)->eth_adev;
+	get_device(&primary_adev->dev);
 	mlx5_devcom_comp_unlock(sd->devcom);
 
-	device_lock(&primary_adev->adev.dev);
+	device_lock(&primary_adev->dev);
 	/* Primary may have completed remove between dropping devcom and
 	 * acquiring device_lock; recheck.
 	 */
-	if (!mlx5_devcom_comp_is_ready(sd->devcom)) {
-		device_unlock(&primary_adev->adev.dev);
-		put_device(&primary_adev->adev.dev);
+	mlx5_devcom_comp_lock(sd->devcom);
+	ready = mlx5_sd_eth_ready(dev);
+	mlx5_devcom_comp_unlock(sd->devcom);
+	if (!ready) {
+		device_unlock(&primary_adev->dev);
+		put_device(&primary_adev->dev);
 		return NULL;
 	}
-	return &primary_adev->adev;
+	return primary_adev;
 }
 
 #ifdef CONFIG_MLX5_ESWITCH
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.h b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.h
index bc8dbc299070..64f36b783c69 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.h
@@ -19,10 +19,11 @@ int mlx5_sd_ch_ix_get_dev_ix(struct mlx5_core_dev *dev, int ch_ix);
 int mlx5_sd_ch_ix_get_vec_ix(struct mlx5_core_dev *dev, int ch_ix);
 struct mlx5_core_dev *mlx5_sd_ch_ix_get_dev(struct mlx5_core_dev *primary, int ch_ix);
 struct auxiliary_device *mlx5_sd_get_adev(struct mlx5_core_dev *dev,
-					  struct auxiliary_device *adev,
-					  int idx);
+					  struct auxiliary_device *adev);
 void mlx5_sd_put_adev(struct auxiliary_device *actual_adev,
 		      struct auxiliary_device *adev);
+void mlx5_sd_eth_bind(struct mlx5_core_dev *dev, struct auxiliary_device *adev);
+void mlx5_sd_eth_unbind(struct mlx5_core_dev *dev);
 
 #ifdef CONFIG_MLX5_CORE_EN
 bool mlx5_sd_is_supported(struct mlx5_core_dev *dev);
-- 
2.44.0

