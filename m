Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798458031;
	b=ldoDkb01WnM77mmWryZ5lIasEXQGxrcki7wHHBeBZ2zH0qcym1rDjLtiDhy4cidzxPbq
	 BlGMQePWe3dpBmPqO8U10HK6/8H8bqaGTZGmXLel6+IBkctCsklHKHcEHIxugkgxoTcIg
	 dV8Si1VjiAoQbxxdg3b5UupOhe/8dZ/wXJ0LQjSM4R8xhsJqgLRlqraSdfV3gQDqACMQj
	 DbG4EOjyVNVKiJXYGJ9ii5Ajsv4EpiFTdFs9gpxfSk0CXc9fdVlL1s+Zpg2LmriEfM4WW
	 v3RgdY/CQTNYwyXXptmtHRUNBTaTDxwJhQP5ZNQKTKveXx+SkP1wpPcAI+jdrQN07HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458031;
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
	bh=PxsYBfXYNwnJ1d2/7UT9s8Go9o0wYcKvCjmvrQimKNk=;
	b=kgiz3rIieBjNSo9Z403BzQfHXk+rMRZTm7n4m+ykXQVSJeVF/YE/lU0ba6uP7qnAxoxz
	 XHXln8CQpAVq/LEaJ6Yazb/l/1rjy9jCzA+WLFmuT4HArwIP8qsn215Xqve/OMuFj7rsp
	 jfowaregX2vKBZKKD1z7dRPiJw+MSj/w2nXlYXZYYEScY3o87IBoiqOLrxordeZuUlHjk
	 V+xHv6RmfYd5iMxAL34N74Kj5UOEbkPkmR9I/9N7aaWlXqe3B4osUNZXijIaQNd0NZ9Sf
	 nwjXFDFOP/Z54d0HSZOZb38UsCQJM7JF4HGbDpZ4JSGC4NxyTuAPH2nPUqO4sMlwhJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Oj+lFMRj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.50
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012050.outbound.protection.outlook.com [40.107.209.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3029606A31F;
	Mon, 28 Dec 2026 11:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3029606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Oj+lFMRj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hejpsiOqV1rXY+H9nDu17M+3ZpbviQzwcUmU7Zhnb0Rcu2xS1/Jx/BcvKNP7uCL31VtwbSw9fKvsaEGRRx+acCNoJe5GygTm7OZjhSItBYmB2wA/hMRsIj9G2yQrFabhFomk3gStfCjMK89d0S70msU7BlE7TkAyZwB+RItwIcEaMxpK0J3LqM7dT5TsNuaVn5CuyuRsLsUT1SLlFER1dpwneWNtVfaDBNvK3mU6q9H3y//cSz+weHaPtQugXlLEuZnQqnqpeB8sy1QUCh3+Dy7iyE/451rvqBIK5TuIMLd6ui14NGxF1fIxq6ql+q1wxOdnMeXL9M/WbGP97u9k0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PxsYBfXYNwnJ1d2/7UT9s8Go9o0wYcKvCjmvrQimKNk=;
 b=ChXnylAxYpGW5eqO7Cm1IWuZVeUe8r8mWAt+qnTQ9xli54oGkmDjlWt+b+PPFIjR+EcSwxtcqiuOeJu2ftWfZfG0o0YB0jU7K4NZdjKeSxCTGy/Adg9BkwovTNfZ9GkyGEeYfJhwb6qWt3WEZpnWb0CDS/66fNg13p0KL/szzPNuQzzdBYWFwgwxYXYNDI/bRGtj5Usy8fy0CHpPgx+EioQOwGsFgypDY5J2BJJ+KuPL4vKNUgeZsEx7ECL6UHtaB2h93PWrMCygUQ4RSiISx8aE/6kXN5dvFZ6BprODgsq6ifXyN2bLeN2lnp9Qz76/TcD80zIR9Vdxg/rocc4b1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PxsYBfXYNwnJ1d2/7UT9s8Go9o0wYcKvCjmvrQimKNk=;
 b=Oj+lFMRjGEF0pqFo3dT4zsU2pnNOUJHbEJxn/kviF4KpBmCYthJQEfhNYCiBO/WpCP8yeIxbyAenz2MvS1jP/J14vJlZjCN5OqqQAPMNWbn2QUEmUk+IVw7sgWT4zdJ4YRn9zhDsa5fg0etMD5NH4pEAvh6OWKAvfJMAYDlz5NYBcPFp5WWMt5wq82wxhJmLVX9rtlUykJqKCePmNKFGtQTGkv8E1qMFP2ICIDdSVKC64+f2DBjAqiGgtO9oJczLbwB6jr5Bm3bAddSMsSJUVygA3SVg1buA8jQGEyYqWCDHNvYvQgBoCe73VGdCVuTxYDtSMrvW0YJYx4zRFI6ifQ==
Received: from DS7P220CA0101.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:25d::7) by
 DM4PR12MB6590.namprd12.prod.outlook.com (2603:10b6:8:8f::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 11:40:25 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:8:25d:cafe::ab) by DS7P220CA0101.outlook.office365.com
 (2603:10b6:8:25d::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 11:40:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:40:24 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:40:09 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:40:08 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 03:40:03 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Boris Pismenny <borisp@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Eran Ben Elisha <eranbe@mellanox.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Rishikesh Jethwani <rjethwani@everpuredata.com>, "Saeed
 Mahameed" <saeedm@mellanox.com>, Saeed Mahameed <saeedm@nvidia.com>, "Shahar
 Shitrit" <shshitrit@nvidia.com>, Tariq Toukan <tariqt@mellanox.com>, "Tariq
 Toukan" <tariqt@nvidia.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net V2 0/2] net/mlx5e: kTLS TX fixes for WQEs in flight
Date: Mon, 28 Dec 2026 13:39:16 +0200
Message-ID: <20261228113918.1124862-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|DM4PR12MB6590:EE_
X-MS-Office365-Filtering-Correlation-Id: 5927089c-8f93-4c8e-ba22-08df64d75cee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Snw8ye49s3EEpEkwWhK/U85bkfQReH+5KE+pM9w7soS7sWQz6Luq6fWqqgAP2I+cUIsGee+BBErCeegpeOhQBLvyw/oWK0VhcxTCWKR4djc7h9er5elWgbLNGDvIuvwZdYrifpKFem3Jf9FPrGc5oF0CbLnNSkAW5bcFlUzsnRcG4AV/+tpfqCgOVFrYKZNAlcZu4CslQbCxvbXGZ58qGtvrnngTdRrMaKGmWMC2JrEtTZxPYMFhsWMRKgqhO09ZJeCEy+0TkgoTHqdfUO0hna+miK9LFf4YAEtoHF+WaLkkXRgzUWpzV46MK9Aau8fbSm5gcdTbeXDTfUDOQRAtc7SxEoKAxCLFn8YeQ77MeqzH5DjDYF13LrZqD8Uq0CcPyYg3TNsU1MgFkuIekUkxJOZY27oRJ7llyaXkN+pR92BlumItbOW11qZjaEFODkBhSSfVkcF67vU+wm3WnjPdcBykLHJGOZerFqBTTNppfVWhpThwZiHtp5Bn9hGjgZ2a0XlM3AssCZmu8dH+Mf8ziN+PIyk3juC1dPemeROmZJEy+dHhXhrSe6BcjpGJUXzfXezqQuj9KeBARBm4hYvqejO4Yw3catkmrxLLdRlc1upgaxRZ15rNREfKPzCaOJNhayQguhc0ML3fduK15b/pwaNPJ5W63kfJkbMyUHV0CDp0WrycV82aP3IMKHqS9XmzlKC4xiVx36+4aWeLbX5fTw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XIzPndHPq38kaW5qOVf1Ht5Foy45bKa/9d3161Vj+gWpl4X56uTjk0E1l2KSDzUcrm3MNLzZAVxfoCOQJ13FslXtWj3u3H4aC3bfEjtitpvvteCjwi2nWVWj5Z+0Fmari5+ofB5qf9qyCj29OU4BM4LuNz3IYOq/gj7/fBqn2nQUNKw0YgLNM+D4RY+KsbbLwgPBoY/JPw8D2ER4kx+aqsnnpPGle45a4PEaFJ5a+TbsRAF57filTlI1SVKCAf4pksj2sX8Oi/r/LU8bcOY1sCQF/Y6yEW7OMVb2WJWVqR1heZWzNpjisR0FYg5K3IV/N3JGkEpo1FQFAuE+XJnW9sjskiwxwnVuhWqsUpP46DeWLZfDDRq+j62FTQJv1FkkC/6fo+OS2NEqHbQlxMbv4F94ZD/3e1i3DldRAwbK1y82VYNyOYwfCSkutx8leXSb
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:40:24.8428
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5927089c-8f93-4c8e-ba22-08df64d75cee
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6590

Hi,

This series fixes kTLS TX offload cases in which the driver releases
the device state of a connection, or takes it as in sync, although
WQEs that were posted for the connection did not execute. Records then
go out wrongly encrypted, or the TIS and DEK are released while still
in use.

kTLS TX WQEs update the crypto and record tracking state of the
connection's TIS as they execute. The series makes sure that:

- An skb that is dropped after WQEs were posted for it is held until
  they complete (patch 1).
- A connection whose WQEs were lost is resynced fully by its next skb
  (patch 2).

Patch 2 fixes an issue that Rishikesh Jethwani pointed out while
discussing kTLS TX TIS reuse for TLS 1.3 rekey [1]. The bug fixed by
patch 1 was found by LLM-assisted code inspection.

Both were reproduced on ConnectX-6 Dx, with a software kTLS receiver
that checks every byte, and each fix was verified there:

- Patch 1: failing the SEND DMA mapping of kTLS skbs released 32 TX
  contexts with WQEs pending in 60 seconds. With the patch, none.
- Patch 2: with the same failures, 2186 of 2217 connections failed
  decryption. With the patch, none did.

A note on patch 2: an error CQE marks as lost every kTLS connection
with WQEs in the range that it retires, including ones that executed
before the failed WQE. This is the safe side: a connection wrongly
marked as lost pays one extra resync, on an SQ that hit an error and
is being recovered, while one wrongly taken as executed is encrypted
with a stale state.

[1]
https://lore.kernel.org/netdev/20261022181751.1349984-1-rjethwani@purestorage.com/
[2]
https://lore.kernel.org/netdev/20261210184843.1791918-4-rjethwani@purestorage.com/

Regards,
Tariq

V2:
- Patches 1-2 of the RFC, for net. Patch 4 of the RFC was applied
  separately, and patches 5-7 will follow as a separate series.
- Patch 3 of the RFC is left out: with [2], an skb without
  skb->decrypted does not reach the driver's kTLS TX handler, so it
  cannot post the params of a context that it does not use.
- Patch 1: hold the dropped skb on a NOP of its own, posted right after
  its WQEs. The flush that follows a drop rings the doorbell.
- Patch 2: adapted to patch 1, with no functional change.
- Shortened the commit messages, and added Reviewed-by from Shahar
  Shitrit.

V1:
https://lore.kernel.org/all/20261109114734.2087878-1-tariqt@nvidia.com/

Tariq Toukan (2):
  net/mlx5e: kTLS, Hold a dropped skb until its posted WQEs complete
  net/mlx5e: kTLS, Resync TX fully after its WQEs were lost

 .../mellanox/mlx5/core/en_accel/ktls_tx.c     | 82 +++++++++++++++----
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   | 19 +++++
 .../net/ethernet/mellanox/mlx5/core/en_tx.c   | 41 ++++++++--
 3 files changed, 120 insertions(+), 22 deletions(-)


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.44.0

