Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974140;
	b=VZ12TOm4OdI2GmKhkYLQYokmmWM0i2i/f7mo2XmRwXQaGJdtdvDqVRzZ1UMlpzA44cei
	 /ikAtw+P9zIKDM4YCyuNNYPSubNXTCxvEdnBg9D0PhOIMG+e6I41Pr//+4FZGq93lERcT
	 S3DHxh0oZHEFUY1K17YHZrH2PvY6TlpiNaRtrOJJ4nNXCn6UYZ5z0I8JY9GwELjNhaYZ/
	 gqYvjCNlzJfWuYggld0FdQtFoX+VfgpQ+l3xKUqIV7KvseOHB6yMOWayoDz3ZF6k7Y/Yt
	 4EYBr5jWJi+caWZcn1O+/kaX5qTKvOetJzemDWvI8CdeWHZrwvBxhamhQ/DZMPG4UXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974140;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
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
	bh=Vley21GPKyojgK7KOX4koFnozH1ZWMTo35uREKuaSGw=;
	b=JuvPMjvjcDvG2LtXgXgn0EsthfidgPHEj88fsrz9SMmbreLohpOZ7/3EJNTFtOK9rbod
	 w4HwZKYA4ZtJktv7Tl8IjCidBYb7Y7G2aNX0Xzkp+mbO/jFDJ5vtEd12Kkas/GTWgXqRu
	 /Z+l2om2ucIU6paZRPe6TldPaeRDj81Mcmysw8ybgwFfxHhtGL/2pd1MXZFOMNJVeTRvO
	 t5dccDPJFoHpPaP21gCaq6SkIsqw90e1ux+1YZmzFnSJ6QUnAU8YC5fseZeuN6D5Dbqtk
	 RSaAOnMIWE7ds4EY2P3LZwjeXun0CAQM1dDuStQ/5Z+nRkut8Pm+ffZ1S3YEnd4RaSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kcoGIC7T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.48
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013048.outbound.protection.outlook.com [40.93.201.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34C3606A327;
	Sun, 29 Nov 2026 17:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34C3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kcoGIC7T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ob3vrZUk1IpuTH4oHWRyFlnMBAsALI9DWjZeM4rSeY3WRSJLmRHPuHzczSZWNgYkj3ex5HV0HdukpKQr5VtnLS878DGJnS7DmKtESVNk16yZwUg2zk5CkGBaaqnP71MpJC3VEZkc1NJXjhE99dGkMnLvhcl+R5Z9lJatEUmOKZQtbvd2n0dwgYXEHDN7Zeu3LrI+8aJKWt8Fw2wuRh98MyXyOaO1mdfajFFy8y4Gnlio7u8vNjO4uiSfwmRSe8oC8Y9gzHkeNDsd+EkY7WixddwSPFMRYRvJ+VE+CVSkPJBCXbia1yDxSzMqqDJhvEJ/j4XH3X8DHIfEsM6ktz6bXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vley21GPKyojgK7KOX4koFnozH1ZWMTo35uREKuaSGw=;
 b=ZRitdx2crK2FJZgy6O0T0fZDuG0xnM69TRgvSNm9D5+1GDjleZ5yCg5eIoEXHLvbl0HOA6RCKHoTG0mF9zxwDON704OdioJ6MWPeiUNE0sdhZKTcTuk+cH6DL13HvyXzWtlr1sY6fj3gk/9l4CcfMNU++dMwGdP46YkO4fGydDsyJBDouLH/qFJ/qpi8qdWhVOFhtm4zL4v3Z55aNu5XxEvN/Y3qbzjjaapDoFXlKl9SYiliv84TmAsLcAphA18bOBgzsN42xooN2ogkiv8L21fHYc08H8LV45ZU/wGmuxMRF5MrdttDGlU8GnJqnksXDnDldnJa6WSO4c6gTgcKKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vley21GPKyojgK7KOX4koFnozH1ZWMTo35uREKuaSGw=;
 b=kcoGIC7Tb4e/MyqG/T10gRUiFzXpesYaHQqupUQek9mg3YZD7paNxgcR5fYJgKJYlM71rJ+KC4TS+pwIoOxRiverKrDiDlrtKK8R6Ok8ctElvUPk5N+qsF6q9xR6F1hHcfGphMRKjXGXc+6N1JSzh0RtzcuwbxJMSQzNVc1L4X38ct/yiLuNC33KcuYXx4RI4xIYjA1XhMv+N5bLkvrMvyKqFJ/UjhzZo8u8vviyGYcDUElTJnMlQv0fmbGpwBgGi+Ab4EEIuRIQYq6un6eJD5Vq8iQbu28+RUPBexC31u+OKV2i7mKUFd4Ix65yV0hrK32zpt4v50ymLLrx2cFlag==
Received: from CH2PR04CA0007.namprd04.prod.outlook.com (2603:10b6:610:52::17)
 by CH3PR12MB7545.namprd12.prod.outlook.com (2603:10b6:610:146::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:42:14 +0000
Received: from DS8PEPF000000E1.namprd05.prod.outlook.com
 (2603:10b6:610:52:cafe::61) by CH2PR04CA0007.outlook.office365.com
 (2603:10b6:610:52::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:42:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000E1.mail.protection.outlook.com (10.167.23.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:42:13 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:04 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:04 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:41:59 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 00/21] mlx5: Adversarial mode for confidential computing guests
Date: Sun, 29 Nov 2026 19:41:25 +0200
Message-ID: <20261129174146.34295-1-yishaih@nvidia.com>
X-Mailer: git-send-email 2.18.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E1:EE_|CH3PR12MB7545:EE_
X-MS-Office365-Filtering-Correlation-Id: 80b66cf2-5173-4b5b-dba0-08df4e401a94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|5023799004|11063799006|6133799003|261009223027099003|261009221227099003|18002099003|3023799007|13003099007|56012099006|10067099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	TjjDNvSsNQn6nyT2G+eKWiB22oNQM4arI1+v/rHQkJS+hHwYHAvq/cBfiA2+tCGcoemkGyz4V1z2xAlDui4K1ff+d3vJiWvAfMfovNgmqMFQQtFpPqoYVCzYdCYAAT13frQ0D85YGIxqe+18irMI5Q71zgiL78Eev4m+GSu3D+z8Z8bXE4xl5FTmK3KIjQJkM0ZBeOmxyhM7m3tMANDowLaWZ97ogNVx6QalRzIj4Te1ADlZcGXJvoEt6EK0enJBSam1WhxetDnsk6ziDDMY0rUpvCONABOhSIdCEG9vR6BlxiGJ/3d3+WQE/YW7xXWAEPQzsQwbiGFsrXKPZSIZi3aLR3ibIJuPUz/fk2I/m9Igx7zvb32Htw+/aDGJjVfyuzZ0l7QMrbJ7lRjYXnMETX4zKDBAHBoDLqA+7sh8f3+ZKyWeE4E4WqaDlb1lcPev5D1Xr9tVDkH1JPdKP0P1Dw9WIKGgKZ3p9XnibpuFZbkwtXbInlaL83OwMrYK0w0w+MtVFuT8Ils0T6FGzdo6XoiRtxNwojH5tnmU/WZH2PD1I2kWe/airFJiVF0AQm0a4ds0IHiTrZiD65i1Xt5RRI0v8ys4MZg35Kh29Ti+g/TdWnv3g/yQlGvZARwBzVIkTRM8LuNF6T+8ofrlmqJDrRb07IdjcyGxjadMjQRAzZEiymRFoYaxdjrdkMQLW92jjn1x2jhHqiJ9uFvjlmMomw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(18002099003)(3023799007)(13003099007)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3xLRCVzFQ2H6krgw7m653qc/It6DIlScgUE+IHfZIgslbiybz8zxbPmygPLllAgJ4h4jhYDyjQq8JrM0EhyGnZLvYJguGgYPjmTsxDz16q7D3ueGsKwyi7+8+tiFl8s17GEpo3EWPfB896nUt+LC70CXSciZHTiwSbuZN4M+poBndPd0pe5XODF2CE57WQkinnMPGmHVRiDjOzYiGwIUTojE0eRO2Z58+etub2L1oK9YcvvtFkQ8+aOrl5YJD+UVVoXYv7krujgbdkIMo9gTFnCwhRTnx1WLvWOOoFyXVQbMUCjEM3wdv4ADrtbBvjmC9sRYnpFGTsAwbaJOK6lvImVNrWKs/OyIVklZk8NgmEHBbHFPgVfUBBVNgKbUA6RayG3xwyQWP1V8S4TN29nvpNqmssUvK9UrX/LXtXxPrziJnAiYINckb8FsLRtuH/xT
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:42:13.9561
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 80b66cf2-5173-4b5b-dba0-08df4e401a94
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7545

In a confidential computing (CC) guest, the hypervisor and any device
assigned to the guest are outside its trust boundary. The mlx5 drivers,
like most drivers, trust the NIC: they use the capabilities, events and
completions it reports to size buffers, index arrays and pick the memory
they work on. A malicious or compromised NIC can turn that trust into
memory corruption or information leaks inside the guest.

This series adds an adversarial mode, in which the mlx5 drivers treat
the NIC as untrusted. It is enabled automatically in CC guests, based on
cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT), with no administrator
configuration. Outside a CC guest the behaviour is unchanged.

The approach is to keep the attack surface small rather than harden
every path. In adversarial mode only the uverbs path is exposed: kernel
ULPs don't bind to the device and unneeded features are not offered.
The data path is owned by rdma-core, which must be aware of the mode.
When it opens a context, rdma-core declares that it supports adversarial
mode, and the kernel reports back that the device is in it, so rdma-core
validates what the NIC writes to the user queues. An rdma-core that
doesn't declare support is refused a context, so it can't use the device
while trusting the NIC. What remains in the kernel validates what it
gets from the NIC. A NIC can always stop working, so denial of service
is out of scope.

We believe that this series provides comprehensive security against an
adversarial device within rdma. Many teams at NVIDIA have been involved
in evaluating the various attack vectors and developing a comprehensive
mitigation, including AI analysis of the driver, fuzzing, and first
principles architecture review. It chooses to block and disable
functions that may open risk, and results in a reduction in driver
functionality rather than leave open potential security holes.

The series is organized as follows:

mlx5_core (patches 1-5)
- Derive adversarial mode from CC guest memory encryption, and keep it
  per device.
- Filter the FW capabilities: start from none, pass through an allow
  list, and validate or clamp the numeric ones, failing the load on
  unexpected values.
- Fail the load when the FW reports fewer EQs than the async EQs need.
- Add helpers to read log-encoded capabilities without an undefined
  shift.
- Add a forced health recovery, for faults the health sensors can't see,
  such as a NIC that keeps answering while forging completions.

Attack surface reduction (patches 6-9)
- Check the FW capability for every QP transport type, and accept the DC
  vendor flags only on IB_QPT_DRIVER.
- Add ib_device::adversarial_mode, set by mlx5_ib from mlx5_core, and
  keep kernel ULPs off such a device by clearing kverbs_provider, so only
  uverbs binds.

UMR completion verification (patches 10-13)
- Verify each UMR CQE against a shadow FIFO of the posted requests,
  instead of trusting its wqe_counter. The UMR CQ is the only CQ the
  kernel polls, so the generic CQ poll path, which trusts the CQE, is not
  used in adversarial mode.
- On a forged CQE, keep the UMR path failed and force the health
  recovery.

Validation of FW reported values (patches 14-20)
- Set the CQ completion handler only once its poll context is set up,
  and ignore completion events for a kernel CQ that is not ready yet.
- Bound port numbers from EQEs and caps.
- Bound RQ/SQ states from QUERY_RQ and QUERY_SQ.
- Clamp the log_max_* shifts used for the CQ, QP and device limits.

Userspace interface (patch 21)
The GET_CONTEXT handshake: the new
UVERBS_ATTR_GET_CONTEXT_FLAG_ADVERSARIAL_SUPPORTED input flag and the
IB_UVERBS_CORE_SUPPORT_ADVERSARIAL core_support bit, also reported by
QUERY_CONTEXT.

The matching rdma-core series [1] declares the support and validates
what it reads from the NIC.

[1] https://github.com/linux-rdma/rdma-core/pull/1844

Changes in V3:
V2: https://lore.kernel.org/r/20261117170914.27410-1-yishaih@nvidia.com
- Rebase on the latest rdma-next. Patch #3 uses the relaxed ordering
  IFC names from commit 82bf8589c13b ("mlx5: Rename IFC bits of relaxed
  ordering fields"). Patches #11, #12 and #18-#20 use the to_dev() and
  mdev helpers of the new base. No functional change.
- Patch #16: handle_port_change() already validates the port, commit
  b60b42559388 ("RDMA/mlx5: Validate port number in
  handle_port_change()"). Only add the ARRAY_SIZE() bound there, and
  update the commit message.
- Patch #21: Commit message improvements, explain why the mode is
  reported through GET_CONTEXT rather than sysfs, and why an rdma-core
  without the support is refused a context.

Changes in V2:
V1: https://lore.kernel.org/r/20261110134320.34408-1-yishaih@nvidia.com
- Patch #2: Keep the mode per device in mlx5_core_dev, set when the PCI
  function is probed. An SF inherits it from its parent function.
  mlx5_is_adversarial() takes the device.
- Patch #4: Reject only a negative count, as 0 completion EQs is valid,
  e.g. for an SF whose max_io_eqs is 0.
- Patch #9: Set ib_device::adversarial_mode from mlx5_core during
  capability init, instead of a mlx5_ib global, and read it in the
  mlx5_ib checks. It replaces V1 patches #8 and #24, and comes after the
  RDMA/core kverbs_provider patch.
- Drop V1 patches #11 and #15. mlx5_ib_poll_cq() checks adversarial mode
  once per call, and then polls only the UMR CQ, by its verifying poller.
  The generic poll path is unchanged, with no indirect call. Patch #12
  carries the rationale.
- Patch #20: Saturate max_res_rd_atom and max_total_mcast_qp_attach with
  check_mul_overflow() instead of min_t(), and cap max_cqe with min().
  Make srq->msrq.max a u32, so the rounded up SRQ size always fits, and
  drop the check after rounding.

Changes in V1:
V0: https://lore.kernel.org/r/20261103163949.1554-1-yishaih@nvidia.com
- Patch #1: Do nothing in the forced work when the command interface is
  down, as the path that brought it down owns the flush and the
  recovery. Fall back to force teardown when fast teardown fails, as
  mlx5_try_fast_unload() does.
- Patch #3: Bound log_min_mkey_entity_size by PAGE_SHIFT, and the max
  mkey entity size caps by BITS_PER_LONG - 1.
- Patch #4: New patch from Dragos, fail the load when the FW reports too
  few EQs to leave a completion EQ.
- Patch #7: Add a Fixes tag.
- Patches #8, #12, #15, #21, #24: Commit message improvements.
- Patch #13: Accept a non-flush UMR error CQE only by moving the UMR
  state from ACTIVE to RECOVER with cmpxchg, and treat it as forged
  otherwise, so a single recovery runs at a time. Narrow the
  mlx5_ib_cq_stop_polling() kernel-doc.
- Patch #15: Fix the comment, the uverbs POLL_CQ command doesn't reach
  this path.
- Patch #17: Cover kernel CQs that are not set up yet. In adversarial
  mode, kernel CQ events are ignored until the first arm, published with
  release/acquire, so a weakly ordered CPU can't see the handler without
  the poll context. Renamed from "Ignore completion events for a CQ
  without a handler".
- Patch #18: Move the port check into handle_port_change(), before
  devr.ports[] is indexed, and drop the now dead check in
  mlx5_ib_handle_event().
- Patch #20: Use check_mul_overflow() for the kernel and user CQ buffer
  sizes.
- Patch #22: Cap max_cqe to the largest CQ size the create path accepts,
  and reject SRQ sizes and buffer sizes that don't fit in an int.

Yishai

Dragos Tatulea (3):
  net/mlx5: Add capability filtering in adversarial mode
  net/mlx5: Catch too low max number of EQs
  net/mlx5: Add macros for reading log-based caps

Yishai Hadas (18):
  net/mlx5: Add mlx5_trigger_health_work_force()
  net/mlx5: Derive adversarial mode from CC guest memory encryption
  RDMA/mlx5: Reject QP transport types not enabled by FW capability
  RDMA/mlx5: Require IB_QPT_DRIVER for the DC vendor QP types
  RDMA/core: Suppress kverbs_provider for adversarial_mode devices
  RDMA/mlx5: Set ib_device::adversarial_mode from mlx5_core
  RDMA/mlx5: Remove duplicate mlx5_ib_umr_context struct
  RDMA/mlx5: Add shadow FIFO infrastructure for UMR completions
  RDMA/mlx5: Verify UMR CQ polling against a hostile NIC
  RDMA/mlx5: Keep the UMR QP failed once a forged CQE is detected
  RDMA/core: Set the CQ comp_handler after its poll context is set up
  RDMA/mlx5: Ignore completion events for a kernel CQ that is not ready
  RDMA/mlx5: Validate EQE port and GSI port before indexing devr.ports[]
  RDMA/mlx5: Validate firmware RQ/SQ state before sqrq_trans[] lookup
  RDMA/mlx5: Clamp log_max_cq_sz shift in CQ size checks
  RDMA/mlx5: Clamp log_max_* shifts in QP and WQ limit checks
  RDMA/mlx5: Clamp log_max_* shifts in query_device and ucontext paths
  RDMA/core: Report and enforce adversarial mode via GET_CONTEXT

 drivers/infiniband/core/cq.c                  |  19 +-
 drivers/infiniband/core/device.c              |   8 +
 drivers/infiniband/core/uverbs_cmd.c          |   5 +
 .../infiniband/core/uverbs_std_types_device.c |  16 +
 drivers/infiniband/hw/mlx5/cq.c               | 278 ++++++++++++-
 drivers/infiniband/hw/mlx5/gsi.c              |   4 +
 drivers/infiniband/hw/mlx5/mad.c              |   2 +-
 drivers/infiniband/hw/mlx5/main.c             |  70 ++--
 drivers/infiniband/hw/mlx5/mlx5_ib.h          |  23 +-
 drivers/infiniband/hw/mlx5/qp.c               |  64 +--
 drivers/infiniband/hw/mlx5/srq.c              |   7 +-
 drivers/infiniband/hw/mlx5/srq.h              |   2 +-
 drivers/infiniband/hw/mlx5/umr.c              | 114 +++++-
 drivers/infiniband/hw/mlx5/umr.h              |   6 +
 .../net/ethernet/mellanox/mlx5/core/Makefile  |   2 +-
 .../ethernet/mellanox/mlx5/core/caps_filter.c | 381 ++++++++++++++++++
 drivers/net/ethernet/mellanox/mlx5/core/eq.c  |   8 +-
 .../net/ethernet/mellanox/mlx5/core/health.c  |  95 ++++-
 .../net/ethernet/mellanox/mlx5/core/main.c    |  17 +-
 .../ethernet/mellanox/mlx5/core/mlx5_core.h   |   2 +
 .../mellanox/mlx5/core/sf/dev/driver.c        |   1 +
 include/linux/mlx5/device.h                   |  20 +
 include/linux/mlx5/driver.h                   |   4 +
 include/rdma/ib_verbs.h                       |   2 +
 include/uapi/rdma/ib_user_ioctl_cmds.h        |   5 +
 include/uapi/rdma/ib_user_ioctl_verbs.h       |   1 +
 26 files changed, 1041 insertions(+), 115 deletions(-)
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c

-- 
2.18.1

