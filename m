Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041479;
	b=abfBYgCeLegiHI8Rrlo5goxCES5Zh5mFMBrsCCh+enKnht9deC4QjLADdbrw3uQ2qghc
	 v/4ftIvMWH9kY5lslD0A4z/BQeDqqy2oCciKIUfz/lp3N1zTFRYjQExSYlJfdlGSBuOmu
	 OattUxonOkZdkkZ4Q165WoBMtDGckRK6QcuI+F1RpOQ/qXgPyVl0TAdipX6mMhLf7gyQ3
	 to/DBHqccZzjZh9X76V36pbBYbwyoWqD4BeboMQjTjOYEf0EkKoiAewvUhr0B+yFu08w0
	 I91h4FlVug5GkqN6xiA8nkhvemMJYOdmsQ/PAZREISmNKzwaY9CwtTd1jcZ5S5UzfwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041479;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-NV-OnPremToCloud:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=USfjpcCNslggKM3R8urIxKo+7+phSiBAEcxIDYXIKQ8=;
	b=3HaYDbnL0CO9ZRgHVq7YN/JWYLBqjX6OcgQ5KWOqie6m5UMjAK7iytSUu7727KbJ2fS5
	 n5TrM8fHVNFe3xsDukBfmRx/zAy9WuqKiplYIXmmS6Zh6bV/ktizVJRJ0qPJkXvrcsqVr
	 71ATQpEQ3Uf8RPwTMySo9iuyCYu0bHezGGiUu1dCm5UIvXtJqfYtiEGjAommZaLcio15G
	 Ck7CRbQwoFw+WLKdJhif4dKUcTurd74lSfwYSJnypksOy2C0CUxF2sJj7qF2/Z+tWIjEg
	 +MFLL+UTyudnRfB0J26YlhPl5/eoLSuSDrDvzeMOyZeLxhy2Bj1DitUUYh2qqt9A2Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WBgoEXDj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.68
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011068.outbound.protection.outlook.com [52.101.57.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFA5606A31C;
	Mon, 30 Nov 2026 12:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFA5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WBgoEXDj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=An3fwPGwix+FGlbB3Q4zlcqoQDPINTIcos4r/4cGtznHe/TXwwNPbfNjTHdvSgMCnoDwPlINyaU2cdBS61fdMIIAAVRTMHAj6R/C5kHdfq+mwSxLr63MZ8qZj2iKAH4ku3P/mPHvv0rNpAV2G9x9kx+9RSRwV0IuCA4AqD/65BINewjUBuDf0X3lDiiPg4l+pO/XKaR396Qq+aG5nN5tm2GNcLLy9AyUj2w1t24Z6BJ2O9ixvxpRAuMQrNVWIIYmvs361BwDnNMZIkqXnrhxTD5dGbs4y0mVy/uW31HrLZyYQoPCRiirf6NSiJm8Wn3qwUCr6mmDFrE+lruPGwFoYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=USfjpcCNslggKM3R8urIxKo+7+phSiBAEcxIDYXIKQ8=;
 b=FMaZHH6+xZB/pucyelFK6u2sj+hPfwmHFA2P6E98vVrGa5HEPMgWXe7QvEpDBvAoDzIpJUSYasKIgC3IWF1r3a3n/4U6EJUslWEVDGdpeATOo7kBKQs4r9XuNMkNFQCg0mAw9+LsGPv6Y4MJaXLvlDyDb4sGWgCzxA2sPV9MblSxRtkmLKRORRKwW9O4+3m8vcm9xpp36txOdz7c7juY7WLkT1dr8NIuQp2WKfl7BXHTH1voymjW7cBU/DLc1DJOgwX8EpxHDErNxwTyAJ9CfjJ1QZF5asu84GqgnZ35v17SKMICQl1NqBQEZaPRErygfn9gNC9FAWZsQKVmf37WkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=USfjpcCNslggKM3R8urIxKo+7+phSiBAEcxIDYXIKQ8=;
 b=WBgoEXDj5tnrsjwEGDpsLU+duenf+VGGR1LqWzP4iMaYqAfIa6hncl8MjFjrSBG+5D3WQZ+ennYtPEhLfcNLk6y/JSnGekWlWMrZ/jEU9Bpgqcal2LXyn7m/V8j0Y5pem3C5KrfvH3HfVam4MRAjBPZMZeley61hzUhNLeXy9Jp5noa/DIBmVNV8pT7onOfvhnqpdl+MFnZMTEfwPKkLghn9IAYSCf+RlFhoALqcjhP5z8Mbh0oTUli4erqGealQrnxDWpcwCyrkh7PpxL8avAeUexxSZ5nL9wseieJp0NnwCUd7TjLXZTj0p+pUqwOGVxCGZpdnynrerWP5Xfr1Pg==
Received: from SJ0PR05CA0019.namprd05.prod.outlook.com (2603:10b6:a03:33b::24)
 by CH3PR12MB7737.namprd12.prod.outlook.com (2603:10b6:610:14d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 12:24:31 +0000
Received: from SJ5PEPF000001CA.namprd05.prod.outlook.com
 (2603:10b6:a03:33b:cafe::41) by SJ0PR05CA0019.outlook.office365.com
 (2603:10b6:a03:33b::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.5 via Frontend Transport; Mon, 30
 Nov 2026 12:24:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 SJ5PEPF000001CA.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 12:24:30 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:24:17 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:24:17 -0800
Received: from [192.168.122.1] (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 04:24:15 -0800
From: Edward Srouji <edwards@nvidia.com>
Date: Mon, 30 Nov 2026 14:24:13 +0200
Subject: [PATCH rdma-next v2] RDMA/mlx5: Don't WARN on a user iova that
 can't be mapped
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261130-mlx5-no-warn-page-size-v2-1-319b66de65af@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAOxqDWsC/4WNQQ6CMBBFr0Jm7RhaRdSV9zAshnaUSaQlLako6
 d1tuIDLn//++ytEDsIRrtUKgZNE8a4EvavADOSejGJLBl3rk1L6guNradB5fFNwOFEBonwZbUt
 MbXM4GttDGU+BH7Js4jsEOxI6XmboSjVInH34bJdJbcA/e1KosNa9argvP2dzc0ms0N74Ebqc8
 w/D1MLYyAAAAA==
X-Change-ID: 20261129-mlx5-no-warn-page-size-d7aea7534cdb
To: Leon Romanovsky <leon@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
CC: <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Yishai Hadas
	<yishaih@nvidia.com>, Edward Srouji <edwards@nvidia.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796041455; l=2262;
 i=edwards@nvidia.com; s=20251029; h=from:subject:message-id;
 bh=S25wlVxu+ig8GbPBSfoZABdEPTVtFUbNXD+Fnkeqybo=;
 b=s159eY82Ay7tCNJdHjGRfpD2bbymzaf/8L/wsmvHOe7aSNE1yZ6ToUbPRXKjDmmQvYzs/cS4W
 dnNoAfnKt+QBqLspqeC91gRZKi0z0oYPCsxYv5oe7prAkvVIbpqcDPK
X-Developer-Key: i=edwards@nvidia.com; a=ed25519;
 pk=VME+d2WbMZT5AY+AolKh2XIdrnXWUwwzz/XLQ3jXgDM=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CA:EE_|CH3PR12MB7737:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a3f09f2-7478-4057-b649-08df4edce283
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	jomVvJj4AL1wtRxJp0xrjZTbv50iqAAXf3iin2Ot3DZYGvXbg20xtm5DAYfujEyWhgrqRIo0bSR0Aaol1dZ9RFhi7AGQuM4MW3WNrkHTEgcWlowbpnywbYTLlZJzqA/0ftztJA8ii7c+h9Ix4Ta+R4xyM0BYaWcJf6X87oZB83h75p/VbcJspDA/RX70mV7s/76WQnGeZ6Xn6jPDzEBF/pCFtERlYaoQRQxJFrvjxyvaXTDrIal93x4FplAKm40XVx5FR5z8Bn1Y4NNTKOqLeGwbUxqEmvoZ7+q353A+ggffOsO5pSsTvDoW8rX0X5mbcYIcKOxEQ/VBPOq/t30TjUBakWSMs+1l6yoyeHoyHj8PPGGH4nl0ztrCs1wzagsmWdXUalWEZwzP1nafnqg1Q6008/TzngH92UrCrO+/382mQjQ0kRgRR0WLnF5cL9k/HOmsiOnDizYtTgsniBeWEUGMWslZwLAlYv4N/HB3D+GYvf37v6dSnnUTHmrQU21rCVOiNeC7CXLrEOk0JhG4bC3g6xVDSl8ga8F/UU/JpmImkGB3lcqJoLSmkRmPguTaeuuaSl+pJVu4XjxQd56P3a/lpKIzDRfRY/gbAdk/7XrfOr1lfNjKll+Y3fipjVUhIABg74077RtNea7uruPiUqPVhwKUd2N5u5MGC79d9nSrnyiidsnLlMgTqyORujqEgiJXFdB50IhikceLcprBRQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dbaPB7urhBqYcpy6/gwVJzmbwBbepqypI2be4umNoFPspNlz3Ir011TO+b1m5tYqiJugnMYNoXH1ATrFWbywndF81s47JmoqsodxZP69BFxw6Z6q/PTan5zO2KxcwW2+mKqsZN+5Kit4WpnMxUVuGK005mqf7HatRTL5w4bISoVlf6+YTbC88Did3HEJ0d87kMftQbuYZ0hgFS5iaZKTM/Kmu/fDTHEyhyT9sPP0nmJaYtkrPSQeB6/Um/pa4sRO2h82UiEe/B6gj5VrM0/OBH8P/7/yf/uZGgY/KRVHAOpZ4hYpDq1XiR53LTCo6E5VoT0g+VMsJvPJ8yL89FhwGITaoseMkssNnSL6v8V2Scbd+7RLA4PQpxo3u8nh6JbjOPLkk0wiCAiOPZ7D6vySh4DatGCquEL3LZVaDSTEQ2CLci9Vn81voFRYYVrnejOd
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:24:30.9792
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a3f09f2-7478-4057-b649-08df4edce283
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7737

From: Yishai Hadas <yishaih@nvidia.com>

alloc_cacheable_mr() and can_use_umr_rereg_pas() warn when no page size
fits the MR. The WARNs rely on ib_umem_find_best_pgsz() never returning
0 for drivers that support PAGE_SIZE, as its kdoc promises.

commit 09ea6837a043 ("RDMA/umem: Be careful about boundary
conditions in ib_umem_find_best_pgsz()") broke that promise, the
function now returns 0 when iova + length overflows. The iova is
provided by the user on MR registration and rereg, so any user can
trigger the WARN and panic a system running with panic_on_warn.

Drop the WARN in both places, and handle it as any other bad input.

Fixes: 09ea6837a043 ("RDMA/umem: Be careful about boundary conditions in ib_umem_find_best_pgsz()")
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
---
Changes in v2:
- Retarget from rdma-rc to rdma-next and rebase onto it, as requested by
  Leon. No functional change.
- Link to v1: https://lore.kernel.org/r/20261129-mlx5-no-warn-page-size-v1-1-02b15ebaea8c@nvidia.com
---
 drivers/infiniband/hw/mlx5/mr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/mr.c b/drivers/infiniband/hw/mlx5/mr.c
index 50c5f39c080f85f0cbefb886fb346e099ec07309..5e84e4a8113784c2157d66e350c725b07b794ef4 100644
--- a/drivers/infiniband/hw/mlx5/mr.c
+++ b/drivers/infiniband/hw/mlx5/mr.c
@@ -448,7 +448,7 @@ static struct mlx5_ib_mr *alloc_cacheable_mr(struct ib_pd *pd,
 	else
 		page_size = mlx5_umem_mkc_find_best_pgsz(pd_to_mdev(pd), umem,
 							 iova, access_mode);
-	if (WARN_ON(!page_size))
+	if (!page_size)
 		return ERR_PTR(-EINVAL);
 
 	mr = _mlx5_frmr_pool_alloc(pd, umem, access_flags, access_mode,
@@ -1130,7 +1130,7 @@ static bool can_use_umr_rereg_pas(struct mlx5_ib_mr *mr,
 	*page_size =
 		mlx5_umem_mkc_find_best_pgsz(mr_to_mdev(mr), new_umem, iova,
 					     access_mode);
-	if (WARN_ON(!*page_size))
+	if (!*page_size)
 		return false;
 	return (mr->ibmr.frmr.key.num_dma_blocks) >=
 	       ib_umem_num_dma_blocks(new_umem, *page_size);

---
base-commit: a8671ee9bde18105775c2307bc71b0933bd24ed4
change-id: 20261129-mlx5-no-warn-page-size-d7aea7534cdb

Best regards,
-- 
Edward Srouji <edwards@nvidia.com>

