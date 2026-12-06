Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796582741;
	b=oMUOC4rIR2a0sEkXs4ZTngGT+6bIGHCk1ZPxtaIWIiD2GJ1nSZm57a0Gssbrt4ldzmkr
	 HqjY3uLYpkw7znWx84rB1Ufx/bWY2D6HZbUEXfdckjMEYznoBdyBboA8zWIZsUIH2SQHI
	 0IN8e///0fkkaLWSU2Cq0APXgRycoMXVpwuVMzdSgZgBnMnUthv6yCvCLrMv9LsNzc1ao
	 Nf4KQllV8n9aXARStlq20LqHhXMhZr/inn++t+2B/8CGvoxU3mnGTYddmelAiHe0YRwM9
	 GL9KCl9ZPjSADetPCqSymgsu9AJ8KpmnbLeyqKc8NoTRkcuQsulgI0TvONd4dDd4Z+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582741;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0SSX9K8fkC7xhsm6F2mT4irni3emWqwD/2SM5sRFkgo=;
	b=YHW6AqBF/bLh3bkmDKe+vD/CA27V7cRU2l1UGs7y2wMfbBZaEkX5P/6dghEsvWpe1mz6
	 uI+TzUzeYcwdWHHdvsKlO0M/bQrwdOWGphF4hOscVzl0FldxesD6Od1FsX8YpFoEnkcfE
	 UJ8X27Nbvtvq6LFViY0qNgJjr8oWoDnls2R3QJHO/8QWFCQHPtjJISX+Wh37o6VaWGCBk
	 MJHB6YZxFOhQCCVJ2icR7/tBecIS2mVUBAVxG2e+TV/MI3IqQksUEnPz93L7FrawLxsbr
	 74TcaijbRjD6nQ6o7cem1cj8cIz052ERFOX/wsh3MAUuhrx8D5bHgzLf17o2NMpb/pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XGZzAb2g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.55
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013055.outbound.protection.outlook.com [40.107.201.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D944F606A31F;
	Sun,  6 Dec 2026 18:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D944F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XGZzAb2g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bTaYs6Wnz86Ign1vtumoKpjb56yBPo4wKiWDxKDLDaGWsulLCZy7ZN7RlMOSg7h5PTEzNacDgj7jtWt7+KzBEeYa92Qchan6TO1oB4WoJUDoObnXiAhxTQnwa76rAfmL5MBDRoEjCXj3xKwQvB+zuWKe/bYn6DBEZxGr4Na/LxNbp1K6mdFWzo/sH4PetDIEL6dzSH7NosqvJqbpyvVEZqxjIxYGwyVi0Z3fspVCHjbJzPFAB42uO2/ec5py6Owk3rC2WRojJ1+OJ/LYJwMSufqHVMYcVXCsu6DHymyR8lb6kx6E8H9mPnlvRadkVZ9+S8NDG7E67KQdzRC78NV53A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0SSX9K8fkC7xhsm6F2mT4irni3emWqwD/2SM5sRFkgo=;
 b=eT1fuN+4DNdYmoXBN0vBKOwcqD//23Vd7ZhCqSDstcwl04HDZMQg0k2wTrFX1m14VcWdECoeEJ1dVYSX+J6PyeWiOIRq2QUDpVxqs52YfFLBY6krbln2BPZcs9R9Hn+nKCWwFprQXvlDIXGSQQFoZ7UNozObU2pXIKN+L2Q9HJtgRTD3wedJ93NdaMKlz9MaQE7gH1ncfiBo7LHzI4KzlFZsCvXqB8lqazhbVw5KqiQ+GWjQ3NtV6vq4RAJUFsKMQB4nzLR56jxddp+J9qR9Qa3Nc8O/yy3t0oXZSPOJjL3gztk5mhkMCbh80ErKNvsD7+mJNH38wS8jeRXLeD8dyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0SSX9K8fkC7xhsm6F2mT4irni3emWqwD/2SM5sRFkgo=;
 b=XGZzAb2gTeAdxUYx/6bHc+xlsx05t0L4X7FBN0MOuiZ+ofUpKndag6jZ0vbjaFRIejK30cEZoWFd3OgGzn4Vv7dR0m85W3VDEaC9f6TGORi3JKxgHQBdoV7xl1j+Au/x8GR8yWRFQjUr8CGj6GFhYOGcxhMYaMaQeg7mglXHx/MJMeUNP5jjUUCyF9ASQTlxoCKmYEPT9ruKqkVq51z9C0sVbTdeokkqGkUZjURVe6IlEv/ZYXVQC9JA+hBAePjVyKh1oVtikm0A+0EUz17zQhezMYimPKnFB3GRq7UqUPCUnOh/RxeheNgp3k001PQSa4V7eZO5gwMNDDzqdXCIFQ==
Received: from PH8P221CA0013.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::24)
 by PH9PR12MB498472.namprd12.prod.outlook.com (2603:10b6:510:42c::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 18:45:37 +0000
Received: from CY7PEPF000000E9.namprd04.prod.outlook.com
 (2603:10b6:510:2d8:cafe::20) by PH8P221CA0013.outlook.office365.com
 (2603:10b6:510:2d8::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 18:45:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY7PEPF000000E9.mail.protection.outlook.com (10.167.247.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 18:45:36 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:45:24 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:45:24 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 6 Dec
 2026 10:45:19 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet
	<corbet@lwn.net>, Leon Romanovsky <leon@kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Or Har-Toov
	<ohartoov@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>, Saeed Mahameed
	<saeedm@nvidia.com>, Shay Drori <shayd@nvidia.com>, Shuah Khan
	<skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net-next V2 0/2] net/mlx5: Expose SW RoCE monitor counter in vnic reporter
Date: Sun, 6 Dec 2026 20:45:07 +0200
Message-ID: <20261206184509.892910-1-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000E9:EE_|PH9PR12MB498472:EE_
X-MS-Office365-Filtering-Correlation-Id: 31000329-cd8d-48cb-c332-08df53c91dd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|7416014|376014|23010399003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	O86I4v8/5mzdsLTNe1qHPH6YFWLvfx1cO3CBzSXdTqAtO087EBi++fBF+CJUKx/Xse1ZvnvMDuf4XIov7snUAi0+370oUgKiugCLoa9KbBtpdaPghj5t4LRO57mKkCsyn18q4RAZnNZV9WeH8bCYexGYWlfrMvTNBDS6j/D7fQpvxVaWjJ705d/4O65zQPj6UPd0fVXWorrO85otH6dgeKX6vsShcqIoM/GtMeq5fxmK9LEOIyxttboawaFReG59RUUJTPgf3fEEXH4oXEz9ie4EEj+eHo7pseIkSHELyx+aR5d/ZxgDz7DcJ6kPeqUfMD7uZRG/SiPpscVe8kxZHOFx/1GaS+9neQIjJJGp5vMOt0LKVfVLlFOVQqRyMptBz8D4O7e9DJFzrKPaOMq+zkPpYp7YzM6jlDTchvkCcULJlqUCkAD0ZqGXS71N6mFdS9qsISPRSqEucLpUtkfhr/TxouyAw1gjFoV9N6GpulO3UK9PEbF/j2TWabTDGukpyoQxCKiVoLfJ0HeCc5mo066dFwVq/OR+bsybU9G2pz1Hu/ZickXgfX8+YX4VeV0lMz/rUk8QnC8lv49ccvhp+JBoiEZ3nEnCenr1ivBM2fyeXuaXV35At14wufIYR64MB8lIMq6Dcv2N2zFoXvfPCu0V7Hw3RqerNyEKJxkMfU7L9yXVZPG+9d2qOZ1cwNca3ASOeWJzK22oE56aPBOW+w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(7416014)(376014)(23010399003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zqOyYmzCsB3xvIXYvA8WuaS9wrDUkO94lGb6ABxYMJEvEfBagHv85126v5XlNAwgJ+eVSQ7UU6ij/yv0gMZVjSlJIz4ENKPPihGJXgTAXatKXvvgrbE+IR2AYiHFK7oVVmMdSTC/cY5/0RUPtK5Zrs5x/AbboXV2J6wVJuKETkhYpscbacEOFvAeLBGvPXu2XO0dLvlsBeBlglNfbCGtjsRAKqySn5AU/jnasHx2Nl6FIaZyDBqLSMZxe9ZWKz7BhzBrsMQTuxq/q8MJhqIawCAQNaUg+mj5I9BW3FWLfP89YGHTyVV/cUR2YSOWeUrr9WbFrcCLv88j66IEa8BGt1HzzXI2s8HIxxbBtTyRg7owk/7/pkXyyTZste96pLfJeZw/j0DEQgQbFus+ZOa4v3XCgYExJTBqoPWRmycaeqKJHV3lJBiTCsSy2BF+hn77
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 18:45:36.2784
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31000329-cd8d-48cb-c332-08df53c91dd2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000E9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB498472

Hi,

This series by Moshe adds the sw_roce_monitor_matched_packets counter to
the vnic health reporter diagnose output in mlx5_core.

Patch 1 allocates the QUERY_VNIC_ENV output buffer dynamically, reducing
the stack usage of mlx5_reporter_vnic_diagnose_counters() by 520 bytes.
As the function can now fail on allocation, it returns an error, and its
callers propagate it.

Patch 2 adds the counter to the vnic reporter diagnose, and documents it
in devlink/mlx5.rst. It is exposed only when the device reports support
through NIC_CAP_REG.sw_roce_monitor_classifier. As NIC_CAP_REG is now
needed by more than one counter, its read moves to
mlx5_reporter_vnic_diagnose_counters(), so that a single read serves all
of its users.

Regards,
Tariq

V2:
- Patch #1 (new): Move the vNIC diagnostic counters buffer off the
  stack, allocating it dynamically and propagating the error from
  mlx5_reporter_vnic_diagnose_counters().
- Patch #2: Reworded the sw_roce_monitor_matched_packets description to
  state that the counter collects statistics only when enabled.

V1:
https://lore.kernel.org/all/20261125212344.243989-1-tariqt@nvidia.com/

Moshe Shemesh (2):
  net/mlx5: Move vNIC diagnostic counters buffer off the stack
  net/mlx5: Expose SW RoCE monitor matched packets counter

 Documentation/networking/devlink/mlx5.rst     |  6 ++
 .../mellanox/mlx5/core/diag/reporter_vnic.c   | 86 +++++++++++--------
 .../mellanox/mlx5/core/diag/reporter_vnic.h   |  6 +-
 .../mellanox/mlx5/core/esw/devlink_port.c     |  6 +-
 4 files changed, 63 insertions(+), 41 deletions(-)


base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
-- 
2.44.0

