Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980998;
	b=nZMIEb3G8hW585fzpdohhZ9Tv0xnXtr68JbYvlGRqbk6urq31H49amkPkS3lp2+Xxi+g
	 FU3bKP7605CcpVpEeLbyv0vwuMBNLY/Wg5wHXblZu5WFQrMFeF2LBDWRZrSu46zaDEcmf
	 blVubLYb0ZxhTymiOfDvnkebJBFlYk8UA15/rndZvFNEVxSIn+3/fDtu2VSo0qIbrKKoi
	 sQh98DIiGe7ZQgOPkFDKsE3s3Y+GkQEVQZcvDN5lXENgXiIWirQ/EZWJS2cqxZR44rwA0
	 C8sPO4BkcCM96N8ANN8lnh565cJBg/A2WCKMCyoYV+Ww6QN0QwyrFl3EkEMG9lTikvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980998;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=Z8sz0dLzzTj2rZg7Zv3AOF0U6Yq/X8heLua7b8nsqHM=;
	b=dIkoTDlQkT2kGGgbTQ+oudaZca7OuegFnW/iZACm/xjDDzI6KlKMhflpxa5OtIdM8g3O
	 Hv5S4xdE3nGa7Er6LQp764lUPsMy26Bn66ILIjgfhhvExl+6keVA6aTdIM96kATIb6mmA
	 LmIbHXi2FQ6cyTwKODJRnObm6RRVL9ec+GjooqAu9ajEIWBwfF/xvMbhCCJffekWozTBk
	 kDSk5qtvBjuNVVUYDdccM2RQb6Qq5ClEaMlSP2Wuh+3WCsAqEh0Wrdn4fePp8IDPLMQRi
	 dNIjz7Poel9nTifXaODDrxq5JQvs1zc0NZ/1rbGTyZjydPPF1KOTon8JRYNOZ2hkZxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YB0TxkNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012043.outbound.protection.outlook.com [40.93.195.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92150606A327;
	Fri, 11 Dec 2026 09:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92150606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YB0TxkNt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QDsivNhLiUai8nAZRsbYlE2PAuvCNxWFoYrdpcZ8TbNqTCcrJoaYswn+fhSymriitPN9qCwz7nbkPfTWkg2Q6l7czy83e1h5r1nWHmePs3zPHN86Mjpa5xYlLry7VARt6JCshnQNzDFCKQAgpwiCE0N31tA7QvNUqMV5XYfVgNzFei5Jx/1qqLXI8C+0h6KA8mplCMp9NA9k46RJklcWpR3uC5S+NBvvGT56PFDRSkPFTjKYqmgrjJCQJn+lTR7G/tKvkhhUVByMDl3BNxW/pgJx7qnLSZZeE3YBQ7wfAoE4gXO63No/NzwJooplZuaJhiU2N8VgyJ8KmskT0ZqQhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z8sz0dLzzTj2rZg7Zv3AOF0U6Yq/X8heLua7b8nsqHM=;
 b=atayTH4TgmaqgdN879h0lpb2umfN3nE6J2UpaCBmYWlsnVJr+DQQgaV0ocWpF1sTEFdK+aCs6l8D+yGtXnou8NrjqJRSFuT4vGDj3gtSh0TxMKqgEMZZ0gmeeOhXpBgGAhIaEuKQk/RS++J3jEBvraats9mFJKnP0HbF4uxQ0YrtXzU9HVc/EaXRwRsSFGOCikc6dEiYwdMydW0g6LByUXKnm34JA2n9A6fzsTutuE8b3iByHJfo3YiE1un86MmVuRP8gXoRem/g0NtxIjLZo/pI2LzD1kTQFWyz5Gn9nbUBOcXfPVl2lsfDhvQSQe0YfHOtKz+YOKZMosLrcbiHZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z8sz0dLzzTj2rZg7Zv3AOF0U6Yq/X8heLua7b8nsqHM=;
 b=YB0TxkNtYuKeS8zQKFFmPaA+Sawi7TPHcgomiJi691OmhXej40uqTh7tu5OhvBUNWv6EFAEhrih1IJsUKby6/BX0jtguUZ17iHtb8kRPXK2Wx9wizWEhAlaejJC6YDWYZAEF0AxctzfQUIztmaukFpl/LK69n9NdUetAVdYkJjI=
Received: from MW4PR02CA0010.namprd02.prod.outlook.com (2603:10b6:303:16d::8)
 by PH7PR12MB6935.namprd12.prod.outlook.com (2603:10b6:510:1b9::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 09:23:09 +0000
Received: from MW1PEPF0001888D.namprd03.prod.outlook.com
 (2603:10b6:303:16d:cafe::42) by MW4PR02CA0010.outlook.office365.com
 (2603:10b6:303:16d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 09:23:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW1PEPF0001888D.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:23:08 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:56 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:56 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 03:22:54 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>, Jiri Pirko <jiri@nvidia.com>
Subject: [for-next v6 4/5] RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes
Date: Fri, 11 Dec 2026 14:52:33 +0530
Message-ID: <20261211092234.1169845-5-abhijit.gangurde@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888D:EE_|PH7PR12MB6935:EE_
X-MS-Office365-Filtering-Correlation-Id: 94494406-ceca-44e9-aeed-08df57685ec4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|5023799004|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003|261021135927099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	K4eaTXDECD9wJmPdQ+lE+5Gyt/rkOSVcvtyeSPutzurFyC9YOg1cZt1W3Rw47D/ySRQVfngowgL3sa3NjpBe01kujnkEjFZXlG6pvE8K4e17EC/h5qe5vyNrOSDhCUOM397CRODxhj3Sy32Ct9E7SF9iU70ZnAcjcgSNJQQAoFcI4s62bY+PbsEB3UunVAQLWJaNzmHBPbrv+yQH1ajeCkXk7ngDWjNLuaNKv3StcXrH0CzvVMB3oIy7J8TwY2SsvNOJQaVV8EaJ4eSerqSjzX0fSQoIpouJ4S5uWSyt3q2EnxAo9gmXqhldUopH8p+aKh8bpTkZqZLuUQKl98FB2xdj3I/ewwWdiJc/7mUbK1PENWyKvQQx0SS92FX+cBD4Lwm/o5XmCEKEqa20aRQnRQgOai/49JDL1Fyae7/E3qgnYEDwfpqqBnZ9Gh0VcHhPw3N63Kjyqe1v8RYda85nFXP7gyyZPCzKs60Kzg+6yM0s9ffvhDRv+odYqXBjSzFgX6fTAfZqtY+HgZwwpyuGa5D1FEvlU5uIVI8fm02bYJNCbnnbMMwzmaOWAb4QzJtP02oyhD7lSrE4X0ED2U8tg/ELtWeJiclhMJug1CU/7T8LvBKYXoNHXYJ2DQzDB1zsounSMjrKM2vhQKfKpgVw6teX7zjFtQJG6Z1a8bfaIsF6saxLKpPOrjly8rq1xFceHW5109Q7JAOoDPqN/O7XAA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003)(261021135927099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qotLo7KJpd8yauusCxBe+LaqM1O2qCDQ6u3/Hc3Hf4OcsGn3hnYjLMf808gyVXkUPe3kpJOChTtb4/0f0EsDXunfBGJaMPx2zB9kTd/mWXOAGHye0R4HkYzsirR9Aw4ANIkioe2bTAbJHfvZKGcfwElCXty6aeebzGlgFU2zO5N3wDtHRmW5OkwzyMqncdiD3//WWGSonJjedHnjQtTbh+dG0kOklVnQ1MMnmhg3lLXPTyhsIqAA7lqKQRYDUEZaVmoKW9l2S1m0X7tcsasYT5xaN8ufAOljjQQMDddajfucC8/cfzfZ5SyooTUvikeDJASg2Ffisf76RdnAyqY56GIAWAuvZZdM8nQiX2GaofJpYc4P7UC6AawgOPi/wbUeTK9RA7lFoalUGqZEsXYB2nffvW2PKwEztbQdSNtz8cFm0rDSbTEn/sOCdWv2v2WC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:23:08.6748
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 94494406-ceca-44e9-aeed-08df57685ec4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF0001888D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6935

Userspace can now pass each enabled CQ ring to create_cq as a
struct ib_uverbs_buffer_desc in a per-UDMA driver attribute, instead
of only as a raw address in ionic_cq_req.

Register two optional UVERBS_ATTR_UMEM attributes,
IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0 and _1, on UVERBS_METHOD_CQ_CREATE
through ibdev->driver_def. Support is advertised to userspace in the
next patch, once the QP rings are handled as well.

For each UDMA index in udma_mask, ionic_cq_get_user_umem() pins the
ring with ib_umem_get_attr() on the attribute for that index. The core
resolves the descriptor, so the ring can be a virtual address or a
dma-buf and the driver does not look inside it. req_cq->addr is not
used when the attribute is present. Without the attribute the ring is
pinned from req_cq->addr with DMA_FROM_DEVICE, as before.

A ring passed in the attribute must be exactly req_cq->size bytes, so
the page table given to the device covers the ring and nothing else.
Any other length is rejected with -EINVAL.

The ring page size is still chosen by ib_umem_find_best_pgoff() when
the page table is built, so a dma-buf whose DMA segments are not page
aligned is rejected with -EINVAL.

A ring passed as a virtual address descriptor is mapped
DMA_BIDIRECTIONAL, because ib_umem_get_attr() derives the direction
from the access flags. The core CQ helpers that map DMA_FROM_DEVICE
only take UVERBS_ATTR_CREATE_CQ_BUF_UMEM, not a driver attribute.

An attribute for a UDMA index that is not in udma_mask is rejected
with -EINVAL. The kernel admin CQ path passes no attribute bundle and
is unchanged.

ionic_cq_req and ionic_cq_resp are not changed, so older providers
continue to use the write command path.

Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 MAINTAINERS                                   |  1 +
 drivers/infiniband/hw/ionic/ionic_admin.c     |  2 +-
 .../infiniband/hw/ionic/ionic_controlpath.c   | 57 ++++++++++++++++---
 drivers/infiniband/hw/ionic/ionic_ibdev.c     | 17 ++++++
 drivers/infiniband/hw/ionic/ionic_ibdev.h     |  2 +
 include/uapi/rdma/ionic_user_ioctl_cmds.h     | 15 +++++
 6 files changed, 85 insertions(+), 9 deletions(-)
 create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h

diff --git a/MAINTAINERS b/MAINTAINERS
index b0793bdcfbc1..49e4ef9509c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1293,6 +1293,7 @@ S:	Maintained
 F:	Documentation/networking/device_drivers/ethernet/pensando/ionic_rdma.rst
 F:	drivers/infiniband/hw/ionic/
 F:	include/uapi/rdma/ionic-abi.h
+F:	include/uapi/rdma/ionic_user_ioctl_cmds.h
 
 AMD PMC DRIVER
 M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
diff --git a/drivers/infiniband/hw/ionic/ionic_admin.c b/drivers/infiniband/hw/ionic/ionic_admin.c
index 0ccd869ad8e6..67ce56acb4dc 100644
--- a/drivers/infiniband/hw/ionic/ionic_admin.c
+++ b/drivers/infiniband/hw/ionic/ionic_admin.c
@@ -575,7 +575,7 @@ static struct ionic_vcq *ionic_create_rdma_admincq(struct ionic_ibdev *dev,
 	vcq->udma_mask = 1;
 	cq = &vcq->cq[0];
 
-	rc = ionic_create_cq_common(vcq, &buf, &attr, NULL, NULL,
+	rc = ionic_create_cq_common(vcq, &buf, &attr, NULL, NULL, NULL,
 				    NULL, 0);
 	if (rc)
 		goto err_init;
diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index ad821d91a468..37e012f0614b 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -95,8 +95,15 @@ static int ionic_pgtbl_init_ring(struct ionic_ibdev *dev,
 	return ionic_pgtbl_init(dev, buf, umem, dma, 1, pg_sz);
 }
 
+static const u16 ionic_cq_buf_attrs[] = {
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0,
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_1,
+};
+
 static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
-				  const struct ionic_qdesc *req_cq)
+				  const struct ionic_qdesc *req_cq,
+				  const struct uverbs_attr_bundle *attrs,
+				  int udma_idx)
 {
 	struct ib_umem *umem;
 	int rc;
@@ -105,11 +112,26 @@ static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
 	if (rc)
 		return rc;
 
-	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
-					req_cq->size, IB_ACCESS_LOCAL_WRITE);
+	umem = ib_umem_get_attr(&dev->ibdev, attrs,
+				ionic_cq_buf_attrs[udma_idx], req_cq->size,
+				IB_ACCESS_LOCAL_WRITE);
 	if (IS_ERR(umem))
 		return PTR_ERR(umem);
 
+	if (!umem) {
+		umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL,
+						req_cq->addr, req_cq->size,
+						IB_ACCESS_LOCAL_WRITE);
+		if (IS_ERR(umem))
+			return PTR_ERR(umem);
+	}
+
+	/* The device is given the pages of the ring and nothing else */
+	if (umem->length != req_cq->size) {
+		ib_umem_release(umem);
+		return -EINVAL;
+	}
+
 	cq->umem = umem;
 	return 0;
 }
@@ -119,6 +141,7 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 			   const struct ib_cq_init_attr *attr,
 			   struct ionic_ctx *ctx,
 			   struct ib_udata *udata,
+			   const struct uverbs_attr_bundle *attrs,
 			   struct ionic_qdesc *req_cq,
 			   int udma_idx)
 {
@@ -147,7 +170,7 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 	INIT_LIST_HEAD(&cq->flush_rq);
 
 	if (udata) {
-		rc = ionic_cq_get_user_umem(dev, cq, req_cq);
+		rc = ionic_cq_get_user_umem(dev, cq, req_cq, attrs, udma_idx);
 		if (rc)
 			goto err_qdesc;
 
@@ -1396,6 +1419,20 @@ static int ionic_destroy_cq_cmd(struct ionic_ibdev *dev, u32 cqid)
 	return ionic_admin_wait(dev, &wr, IONIC_ADMIN_F_TEARDOWN);
 }
 
+static bool ionic_cq_unused_buf_attr(const struct uverbs_attr_bundle *attrs,
+				     u8 udma_mask)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(ionic_cq_buf_attrs); i++) {
+		if (!(udma_mask & BIT(i)) &&
+		    uverbs_attr_is_valid(attrs, ionic_cq_buf_attrs[i]))
+			return true;
+	}
+
+	return false;
+}
+
 int ionic_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 		    struct uverbs_attr_bundle *attrs)
 {
@@ -1406,7 +1443,7 @@ int ionic_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 	struct ionic_vcq *vcq = to_ionic_vcq(ibcq);
 	struct ionic_tbl_buf buf = {};
 	struct ionic_cq_resp resp = {};
-	struct ionic_cq_req req;
+	struct ionic_cq_req req = {};
 	int udma_idx = 0, rc;
 
 	if (udata) {
@@ -1425,13 +1462,17 @@ int ionic_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 		goto err_init;
 	}
 
+	if (udata && ionic_cq_unused_buf_attr(attrs, vcq->udma_mask)) {
+		rc = -EINVAL;
+		goto err_init;
+	}
+
 	for (; udma_idx < dev->lif_cfg.udma_count; ++udma_idx) {
 		if (!(vcq->udma_mask & BIT(udma_idx)))
 			continue;
 
-		rc = ionic_create_cq_common(vcq, &buf, attr, ctx, udata,
-					    &req.cq[udma_idx],
-					    udma_idx);
+		rc = ionic_create_cq_common(vcq, &buf, attr, ctx, udata, attrs,
+					    &req.cq[udma_idx], udma_idx);
 		if (rc)
 			goto err_init;
 
diff --git a/drivers/infiniband/hw/ionic/ionic_ibdev.c b/drivers/infiniband/hw/ionic/ionic_ibdev.c
index b4d4544bb7ac..e64c8e891f30 100644
--- a/drivers/infiniband/hw/ionic/ionic_ibdev.c
+++ b/drivers/infiniband/hw/ionic/ionic_ibdev.c
@@ -11,6 +11,9 @@
 
 #include "ionic_ibdev.h"
 
+#define UVERBS_MODULE_NAME ionic_rdma
+#include <rdma/uverbs_named_ioctl.h>
+
 #define DRIVER_DESCRIPTION "AMD Pensando RoCE HCA driver"
 #define DEVICE_DESCRIPTION "AMD Pensando RoCE HCA"
 
@@ -217,6 +220,18 @@ static void ionic_disassociate_ucontext(struct ib_ucontext *ibcontext)
 	 */
 }
 
+ADD_UVERBS_ATTRIBUTES_SIMPLE(
+	ionic_cq_create,
+	UVERBS_OBJECT_CQ,
+	UVERBS_METHOD_CQ_CREATE,
+	UVERBS_ATTR_UMEM(IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0, UA_OPTIONAL),
+	UVERBS_ATTR_UMEM(IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_1, UA_OPTIONAL));
+
+static const struct uapi_definition ionic_uapi_defs[] = {
+	UAPI_DEF_CHAIN_OBJ_TREE(UVERBS_OBJECT_CQ, &ionic_cq_create),
+	{},
+};
+
 static const struct ib_device_ops ionic_dev_ops = {
 	.owner = THIS_MODULE,
 	.driver_id = RDMA_DRIVER_IONIC,
@@ -376,6 +391,8 @@ static struct ionic_ibdev *ionic_create_ibdev(struct ionic_aux_dev *ionic_adev)
 
 	ionic_stats_init(dev);
 
+	ibdev->driver_def = ionic_uapi_defs;
+
 	rc = ib_register_device(ibdev, "ionic_%d", ibdev->dev.parent);
 	if (rc)
 		goto err_register;
diff --git a/drivers/infiniband/hw/ionic/ionic_ibdev.h b/drivers/infiniband/hw/ionic/ionic_ibdev.h
index 8e7e52c9f492..6cf8bad98672 100644
--- a/drivers/infiniband/hw/ionic/ionic_ibdev.h
+++ b/drivers/infiniband/hw/ionic/ionic_ibdev.h
@@ -10,6 +10,7 @@
 #include <rdma/uverbs_ioctl.h>
 
 #include <rdma/ionic-abi.h>
+#include <rdma/ionic_user_ioctl_cmds.h>
 #include <ionic_api.h>
 #include <ionic_regs.h>
 
@@ -490,6 +491,7 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 			   const struct ib_cq_init_attr *attr,
 			   struct ionic_ctx *ctx,
 			   struct ib_udata *udata,
+			   const struct uverbs_attr_bundle *attrs,
 			   struct ionic_qdesc *req_cq,
 			   int udma_idx);
 int ionic_post_create_cq_cmd(struct ionic_cq *cq,
diff --git a/include/uapi/rdma/ionic_user_ioctl_cmds.h b/include/uapi/rdma/ionic_user_ioctl_cmds.h
new file mode 100644
index 000000000000..98bb8d7238e6
--- /dev/null
+++ b/include/uapi/rdma/ionic_user_ioctl_cmds.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/* Copyright (C) 2026, Advanced Micro Devices, Inc */
+
+#ifndef IONIC_USER_IOCTL_CMDS_H
+#define IONIC_USER_IOCTL_CMDS_H
+
+#include <linux/types.h>
+#include <rdma/ib_user_ioctl_cmds.h>
+
+enum ionic_ib_create_cq_attrs {
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0 = UVERBS_ID_DRIVER_NS_WITH_UHW,
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_1,
+};
+
+#endif
-- 
2.43.0

