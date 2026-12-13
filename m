Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797185496;
	b=J/clv7IH/xCrwfTJ3Tv1n7k9s6fYQ+g52MH9vnqPtnYTgBt4Ov02inqsxNyxnPQyZjty
	 5KrbfS9ncoaSmtwsohPb3NRvciwmS+s3TRjXsrEtFrr7W5513k5FdS2+0kU97nqsypfoF
	 P3JD5tdLxTI501B1yFyMIeaJmJ3Zz5O9dKKUEZXJBKOZGVXxuCXr/AzgApd+OoGPeK0vC
	 47XKHAu7DgiFHtM6QT1EHm4vFY2OQp52977rnAz6QeDxY+Z/7o+g4EPt6XsxkXup641of
	 Omy4+nWU4IXj51KBW0iS4zSGrRc9uQN2oYdPtxlpId0ibuUL5By5nD+yhfrV+L5cKNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185496;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=HjytZfw98pQBFvBdmYHSWXBJ7tHoEHVPNI5WmoYf+hU=;
	b=ebSOqVW+yZuKQYkg5ibl4NX4DeJR1HYkwjRX23+VEauPpJR669+5A0Imb7YFRY48mZiR
	 tEbxOpMTqiSkQOzgd6n59CT9hlqpyt9nqPEbd/Ymoc4raiB5reqE8fWQsqU+Jd3YJnHdc
	 OVD3SDK1eKoqWcxJLjMXk2NzS9yN0lTa2PfW2MZRriVzd+L4FjMoikjCVLGN9H2dja6EK
	 1v/Jb+HKqoigKNKyNFe4mVt/N1e9QLWqdMesA7/3+hQk8obo9e6cRM455hdcn7+hJ20BF
	 4SbEk6f+tK8PNE1FaO4ZyzKkc9UVz5vP5eeqWlvQCX5p2+VMm/2sJACEUo3Q72+RT3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=maeTd8Pu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.38
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010038.outbound.protection.outlook.com [52.101.56.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15659606A31D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 18:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15659606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=maeTd8Pu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ihFxpBLp5KY1PICnp37dI/hWKvkPpuOTX9HgbldR/2ohURmksg0p/yAx2AEkF/3V/FeTFJygtdC0F3PYvdCctjet2rGOmB30fUkP94T/OSuS17jQQBtjVETSaiU/jJIqR+2jWCLsUBwY+Ld8NeSthubyfDiBVQ8sayiH3IvS5kpIDVUv7sjuEWYkyJSh4AJ1Hz+xw59AyTidSACt8ezLs+wZozoYMWtzJA5ic4n1CsKgxTnh5pgmnvo32hZ3ii7xkC93JHwPLJJs5Z1w20hGnrK4cy6sibHaMLg23APR5KcSEyg3qpe2ztnF8ZxIlCQCQj5C+pQdZKl/yeFW9Byb4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HjytZfw98pQBFvBdmYHSWXBJ7tHoEHVPNI5WmoYf+hU=;
 b=Di7d2JeMt7teGQW0zcOeGeFZ9noWss6XKZb2b2ycQaiIkNPs9qrGKAdlrUo8zuhaADcy1aF1W83Mj+/EdktRWHoLdcDi37rEfTWw/4wGlsMeB22FLzmSODetGk1J+Wtr9vbyCL7a/h6x+qwjzf7UowJHvsn4S3FmoC1TOpNKaqACboNEKvWLPp5wciJkoTMLGW3djx0txKCXtPgmUHKEmhV+KoBacdX4/pPfVhezRDPU0XjzosL5g1Ilrnr/RsKfd5bEriHjwFcecvbyD0A+riff3pmLaG4puOL7w/G/G3jYNBTFFFhY00w40EFsSkNEjuuN+GIp3I/O/qO2V9/Ujw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HjytZfw98pQBFvBdmYHSWXBJ7tHoEHVPNI5WmoYf+hU=;
 b=maeTd8PuvkAZ7u00cUn1FLb2bwCvh6rwv6KKcjcu34gLvudLU+XaC4r8+t0/zZgX2HMpRHQNvz7sgIdBiJjd+K6nOanz/wqxaDcGoNOFdm3+B1LZC5LE5A2jvCUu34TjtRGJkwmeDuOhjh+UuoBpGal03v+PTY9rirDlimyCUv5p2qKY/MWLrpgoqiW97OBEuqM30MnpooHwW0ufroU9dZAei5h9D9fWdviAQM91mO5UyFhaFJVFwM20yI0GSJ5qQ5Jb9BzfcYY9tz2lSqqdXXpSTW/8g/8LWaFfeXocaWC+apLTJNUwcYwcBrXHYh2+8rDEb+7ICGPKecU68V4xTA==
Received: from PH0PR07CA0073.namprd07.prod.outlook.com (2603:10b6:510:f::18)
 by DM4PR12MB7669.namprd12.prod.outlook.com (2603:10b6:8:106::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 18:11:29 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:510:f:cafe::3) by PH0PR07CA0073.outlook.office365.com
 (2603:10b6:510:f::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 18:11:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:11:28 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:11:20 -0800
Received: from yoav-mlt.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:11:18 -0800
From: Yoav Cohen <yoav@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>
CC: <jholzman@nvidia.com>, <omril@nvidia.com>, <ofer@nvidia.com>, Yoav Cohen
	<yoav@nvidia.com>
Subject: [PATCH v2 1/1] RDMA/cma: Pass AF_IB private data through unmodified
Date: Sun, 13 Dec 2026 20:11:07 +0200
Message-ID: <20261213181107.37439-2-yoav@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261213181107.37439-1-yoav@nvidia.com>
References: <20261213181107.37439-1-yoav@nvidia.com>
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|DM4PR12MB7669:EE_
X-MS-Office365-Filtering-Correlation-Id: fe04d770-cd8c-4b2c-de91-08df59448261
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261009221227099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	fB/dNgsX28HSjQhBMK8C5YYS2a6FsdUX99Pid+9Hv8vqR2ucRx9K3YvsPOfl/Fl9lGTPpVsdO4OhZ6eFVViHkl1ht32CdOCNO9mbmjGf0SOmG3F8Do9gCrBh7zXBWzhSWb5ud493qrJOy9Ic8XiJvU97vNi+tPT+jomFK2vnHa9K3shW5+H8aqnyqkUPVKQ87RWQdPzMF50m4QGw5oeuVAFKXyzO8Ml8CPIoD6UezZhTuq+JA967x7RNth6pymVmNHWh2bWDGCh8agX0XumdaEedleZViSYsFbrzcw+IcImlpxRHOa+fftNbXrUM1emrT/Txd1SLAQ+4rZmunHby9VnPlAR/nT5C0jAuNDpnSXOkHbubC6jdLc9zQpX/I0Ao2uuxyWuXgDAd0HHBO2CSavq+J4gPJ1sLV12bfp0y0jSh3drnIhmdVctb+L0UOVyF+YVsXCQEL96xa1szhLxNmFnxL0BSSxvH+0LM0nxg/qWRaxovnjszUZi+58y+fr5pAEC78gDDMzDG7rSCJ7EmxpV3BGbiADI3sOX6icnbGY6vhF0HmS4FWj39hx7tZmUR3FpuSaECF96Jf19L+eNdEL3XfNovdVjpSef/vEnBayuFNtrxYhvQ/H8hetI4c2IFqbOW1/ePbxJMEj+/bzCMtk8kzqdEbjHde/iJYc9CZaycvuwnYF7LsNtr5pzdoVDBBUbIW7tJgfszVA2IFsNDFw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261009221227099003)(6133799003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UWi7zid7i+R1XE7Oy86J4fbO42iIChysoA4bCcLSYAVcJ/NbUo+PrRXW5usYt0VZKT8Kdewliek7G4ikQWVU+9IUfkcpD1OrSTIInq0J4ndYf+wLpv1uM4lGIfZLkDhrD/q1gyScC4qgf/8GRrUDuKQiug3EeA54VUHV6psySMuYk/K52ku6plr5yXFJBZK65fN+u9AiYv25o6apJnnQyrPM7bQBiG35CpCCoUKKs/H7mN7/m1Q3yKKVYKzrcB5P6JAdRwOpu5upYkbEaa6xM8BeKGnz7Yuf0ZHoF1jraqE4forgwst5N0N9sx+8Kt2D6uVsIcezol7gAiVGoiz6k+ekqVFKKhEQoco7qZfRUXUvo4bFzwOK1bXRgp0ex3zSvUEVcBGsrppQedsUqzz2MJO4ZRaPGIKjZEBLyBvu8L3p4G1Y3BUUAv9cy8t+5Ko/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:11:28.9712
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe04d770-cd8c-4b2c-de91-08df59448261
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7669

AF_IB has no CMA header, so its private data starts at offset 0. The
active side still writes CMA_VERSION into the first byte, and the
passive side parses the private data as a CMA header before choosing a
listener, so a request is rejected if its first byte is not 0, or if
its first bytes look like an IP header that leads to no IP listener.

Don't write the header for AF_IB. On the passive side, when the private
data doesn't lead to an IP listener, look for an AF_IB listener on the
service ID. AF_IB listeners got any private data before commit
4c21b5bcef73 ("IB/cma: Add net_dev and private data checks to RDMA CM").
Requests that reach an IP listener are routed as before.

A passive side without this change still rejects AF_IB requests whose
first byte is not 0.

Fixes: e8160e159309 ("RDMA/cma: Expose private data when using AF_IB")
Fixes: 4c21b5bcef73 ("IB/cma: Add net_dev and private data checks to RDMA CM")
Signed-off-by: Yoav Cohen <yoav@nvidia.com>
---
 drivers/infiniband/core/cma.c | 54 +++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d1acf7..0c266e709b43 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -1841,28 +1841,11 @@ static struct rdma_id_private *cma_find_listener(
 }
 
 static struct rdma_id_private *
-cma_ib_id_from_event(struct ib_cm_id *cm_id,
-		     const struct ib_cm_event *ib_event,
-		     struct cma_req_info *req,
-		     struct net_device **net_dev)
+cma_lookup_listener(struct ib_cm_id *cm_id, const struct ib_cm_event *ib_event,
+		    struct cma_req_info *req, struct net_device **net_dev)
 {
 	struct rdma_bind_list *bind_list;
 	struct rdma_id_private *id_priv;
-	int err;
-
-	err = cma_save_req_info(ib_event, req);
-	if (err)
-		return ERR_PTR(err);
-
-	*net_dev = cma_get_net_dev(ib_event, req);
-	if (IS_ERR(*net_dev)) {
-		if (PTR_ERR(*net_dev) == -EAFNOSUPPORT) {
-			/* Assuming the protocol is AF_IB */
-			*net_dev = NULL;
-		} else {
-			return ERR_CAST(*net_dev);
-		}
-	}
 
 	mutex_lock(&lock);
 	/*
@@ -1914,6 +1897,36 @@ cma_ib_id_from_event(struct ib_cm_id *cm_id,
 	return id_priv;
 }
 
+static struct rdma_id_private *
+cma_ib_id_from_event(struct ib_cm_id *cm_id,
+		     const struct ib_cm_event *ib_event,
+		     struct cma_req_info *req,
+		     struct net_device **net_dev)
+{
+	struct rdma_id_private *id_priv;
+	int err;
+
+	err = cma_save_req_info(ib_event, req);
+	if (err)
+		return ERR_PTR(err);
+
+	*net_dev = cma_get_net_dev(ib_event, req);
+	if (IS_ERR(*net_dev)) {
+		err = PTR_ERR(*net_dev);
+		*net_dev = NULL;
+	} else {
+		id_priv = cma_lookup_listener(cm_id, ib_event, req, net_dev);
+		if (!IS_ERR(id_priv))
+			return id_priv;
+		err = PTR_ERR(id_priv);
+	}
+
+	id_priv = cma_lookup_listener(cm_id, ib_event, req, net_dev);
+	if (IS_ERR(id_priv) && err != -EAFNOSUPPORT)
+		return ERR_PTR(err);
+	return id_priv;
+}
+
 static inline u8 cma_user_data_offset(struct rdma_id_private *id_priv)
 {
 	return cma_family(id_priv) == AF_IB ? 0 : sizeof(struct cma_hdr);
@@ -4223,6 +4236,9 @@ static int cma_format_hdr(void *hdr, struct rdma_id_private *id_priv)
 {
 	struct cma_hdr *cma_hdr;
 
+	if (cma_family(id_priv) == AF_IB)
+		return 0;
+
 	cma_hdr = hdr;
 	cma_hdr->cma_version = CMA_VERSION;
 	if (cma_family(id_priv) == AF_INET) {
-- 
2.50.1 (Apple Git-155)

