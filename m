Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418540;
	b=hNZiHHVuoWGDWBwieB7AH/l4B6x8ec1fPAqrYKXUKPL/WvBDx/zT6WClqatzgvYw7zUU
	 fCeapMdBP+hAcwZlE2X6IFT/WTLIALut9CtZxAh5Vfv6IyPMFSGzo8jy6S1+tUhcLY+Wx
	 TjI3jJnC/AtVc70W4bEdqzIxi2g4VU1x66E+ihBMa/Cy+4KLc4TFDezvQv/4Xi0FYgbG9
	 iih0Zsoz6+9VikfQV8IqC9KAfdciZGIzfoEWdENlbM6JxeN2AYVW8VjEkoBF8W1l8csf9
	 D9OnVG4rEMGQVtK0pxIyAbL4mYCtgT1nd6CUHO5XPFNJnmz2H37j6LtqTz1KpunCsaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n652uLzhBOvX8HwZx6HW6e902B0MBxU62UhPv6iBe2o=;
	b=4akeAQeQlPT89+DitguGksHPLq6EGT0VhKSLdIhyYzD1ASjcYPZJYa7P5ITntfUgbAZl
	 v5xVh7G6AL07QuSHY+7vktiLdNvEcozLh7i7x1OadLrNvw7eIb5jdzxsMeWN//CsxXBXU
	 JBXyer2RLs7ZOE+w1iEDcLZBenjyNTc35Mm3yloRrYNL3SME0YAd6fHOX7wuUmoUhqSFc
	 i4pwMwYYY1TolAssOCABiQc4iKl8HD2oAoFMQWYH9O71y2oxITPxIqu7EAHV6Kd1CG9OO
	 /6Me4xl8slxo5uLk9cRg8+tk5a+QWRPceGIZSu987YKZDEV+t2AJXVilAszyqpXyX8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BkgYl2wj;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EA5606A31F;
	Wed, 16 Dec 2026 10:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BkgYl2wj
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UMHI3191047;
	Wed, 16 Dec 2026 10:55:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=n652uLzhBOvX8HwZx6HW6e902B0MBxU62UhPv6iBe
	2o=; b=BkgYl2wj1BfJauLf+55n+GJojudSGNiScTE2+3QmNBNM5mQ9hAgl2ieLS
	d3eeJLuBUzIeHxlnQikrzchHlVEzo6/aD5GM6TRCvbaEla23vYHOWWIXfMosx0TE
	hOKbbDmNxZjnLszYappT2JGY3A4YmKOTclOSmCreYZANpqq2ibTlUkmSnzluPa4j
	hwFp+O7mNEn8nmL2jZ9K+qjiGz5k3RiRojtqELQB85fzbUWJ7/Bw6A994TtrlvN3
	nyVIxuXlNooPPOR5VqI7CZu5XFfdLbFNZr0Jf4Xd8fqiPizOcmvynYAbhtJ8iJ/F
	o1esdkBqcvMs00Z+eJe8RNf83B2JQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwdbet-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:55:29 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JNSb3073955;
	Wed, 16 Dec 2026 10:55:29 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvf8r16-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:55:29 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGAtSCP38601352
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:55:28 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ADEEA5805F;
	Wed, 16 Dec 2026 10:55:28 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5BED058059;
	Wed, 16 Dec 2026 10:55:24 +0000 (GMT)
Received: from mahanta-jambigi.bl1-in.ibm.com (unknown [9.123.8.4])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:55:23 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, Etienne AUJAMES <eaujames@ddn.com>,
        Parav Pandit <parav@nvidia.com>, zhenwei pi <zhenwei.pi@linux.dev>,
        Rosen Penev <rosenp@gmail.com>, linux-rdma@vger.kernel.org,
        Mahanta Jambigi <mjambigi@linux.ibm.com>, stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/core: keep the GID table alive for GID entry references
Date: Wed, 16 Dec 2026 16:25:23 +0530
Message-ID: <20261216105522.79998-2-mjambigi@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b226e22 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=K7jB8_BtS57gnBk5RlMA:9
X-Proofpoint-ORIG-GUID: QIuKk4yVGjkFPYJ2l0oST-jd5A2GxV-K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX8tunVzwj8rzb
 kBUw8uJ+w5zilj28laqGeTshm1rmRzHTcoeOWDJ3qJp2J4rTtD4jNk8j1e8pIkXbvrB8eQhy3uy
 rzEvV6OndzPTvLmIlODi/FYQuVe+lGA=
X-Proofpoint-GUID: fjqdIKWszgNe2FH1D_fYQY5J5lt0Ml7r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX04ZxPBloQdTn
 dW2DuF14X4xWnrB83/FtF1jtKv7hE2XIXX4NLhcYyLrJJHAMBi4Mf96wUYNJJlJ2Ct0uLu5thlS
 /AugMHgVrXYJ3zNrDFmPSnz7sYuDZakm2hSI++NDI8PxGJX9GN4RKrAWIKSvDw1LI1B3pKLJEjc
 4GYwuhDoEWfNjT7wq8+eQl9FnqN1NVQAhRk+k9GoIintUstOrEvjiogFSWjP3mqzmqYFZqHZpk9
 e93uugl3vwvxrk03tFQkxqf3ZwnJWPNsnPGCS30PQOOVuzPSFcI9zcahtZY/vM5t2EGI8hDiype
 RHaCFEWdqaPno5TUAhGyLHXlraSxH/xxQ6phxHoFTIPkKdoidl5jxNXGK+Is6s3REosRFy1OG2V
 WhyD38592dMVnpL8Xg4tzF+ngmQOuVkxTjhvuJbD5AZCqp+AaqQbAJi/BtLk6udTjWLtuiNolV5
 jwknbWKOtwW5EaOOVlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160041

free_gid_work() re-derives the GID table from
device->port_data[port].cache.gid. A client can hold a GID attribute
reference (rdma_get_gid_attr()/rdma_hold_gid_attr()) past device
unregistration; release_gid_table() warns about the entry and frees the
table, and gid_table_release_one() then clears cache.gid. When the
client later drops its reference, the delayed free_gid_work() runs
without a table and dereferences NULL in mutex_lock(), panicking the
kernel.

Give the table a reference count, store it in the GID entry and take a
reference for every entry. release_gid_table() drops the owner reference
and the table is freed when the last entry is freed, after the table
lock is dropped in the work path. The release-time leak scan runs under
table->lock so it cannot race a concurrent entry free, and the work uses
entry->table instead of looking it up through port_data. The dev_dbg()
in the free path is dropped: it dereferences the device, which may
already be freed when the delayed free runs.

Found by code inspection; reproduced by holding a GID attribute
reference across device removal: the release reports the GID entry ref
leak and the delayed free oopses in mutex_lock().

Fixes: b150c3862d21 ("IB/core: Introduce GID entry reference counts")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 drivers/infiniband/core/cache.c | 42 +++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/drivers/infiniband/core/cache.c b/drivers/infiniband/core/cache.c
index 647a547e2d7f..3c65e989bd4a 100644
--- a/drivers/infiniband/core/cache.c
+++ b/drivers/infiniband/core/cache.c
@@ -84,6 +84,7 @@ struct roce_gid_ndev_storage {
 
 struct ib_gid_table_entry {
 	struct kref			kref;
+	struct ib_gid_table		*table;
 	struct work_struct		del_work;
 	struct ib_gid_attr		attr;
 	void				*context;
@@ -97,6 +98,7 @@ struct ib_gid_table_entry {
 };
 
 struct ib_gid_table {
+	struct kref			kref;
 	int				sz;
 	/* In RoCE, adding a GID to the table requires:
 	 * (a) Find if this GID is already exists.
@@ -234,14 +236,18 @@ static void put_gid_ndev(struct rcu_head *head)
 	kfree(storage);
 }
 
-static void free_gid_entry_locked(struct ib_gid_table_entry *entry)
+static void free_gid_table(struct kref *kref)
 {
-	struct ib_device *device = entry->attr.device;
-	u32 port_num = entry->attr.port_num;
-	struct ib_gid_table *table = rdma_gid_table(device, port_num);
+	struct ib_gid_table *table =
+			container_of(kref, struct ib_gid_table, kref);
 
-	dev_dbg(&device->dev, "%s port=%u index=%u gid %pI6\n", __func__,
-		port_num, entry->attr.index, entry->attr.gid.raw);
+	mutex_destroy(&table->lock);
+	kfree(table);
+}
+
+static void free_gid_entry_locked(struct ib_gid_table_entry *entry)
+{
+	struct ib_gid_table *table = entry->table;
 
 	write_lock_irq(&table->rwlock);
 
@@ -265,8 +271,14 @@ static void free_gid_entry(struct kref *kref)
 {
 	struct ib_gid_table_entry *entry =
 			container_of(kref, struct ib_gid_table_entry, kref);
+	struct ib_gid_table *table = entry->table;
 
 	free_gid_entry_locked(entry);
+	/*
+	 * del_gid() only runs while the device owns the table, so dropping
+	 * the entry reference here cannot be the last table reference.
+	 */
+	kref_put(&table->kref, free_gid_table);
 }
 
 /**
@@ -281,17 +293,17 @@ static void free_gid_work(struct work_struct *work)
 {
 	struct ib_gid_table_entry *entry =
 		container_of(work, struct ib_gid_table_entry, del_work);
-	struct ib_device *device = entry->attr.device;
-	u32 port_num = entry->attr.port_num;
-	struct ib_gid_table *table = rdma_gid_table(device, port_num);
+	struct ib_gid_table *table = entry->table;
 
 	mutex_lock(&table->lock);
 	free_gid_entry_locked(entry);
 	mutex_unlock(&table->lock);
+	/* the table may be freed here, after its lock is released */
+	kref_put(&table->kref, free_gid_table);
 }
 
 static struct ib_gid_table_entry *
-alloc_gid_entry(const struct ib_gid_attr *attr)
+alloc_gid_entry(struct ib_gid_table *table, const struct ib_gid_attr *attr)
 {
 	struct ib_gid_table_entry *entry;
 	struct net_device *ndev;
@@ -312,6 +324,8 @@ alloc_gid_entry(const struct ib_gid_attr *attr)
 	}
 	kref_init(&entry->kref);
 	memcpy(&entry->attr, attr, sizeof(*attr));
+	entry->table = table;
+	kref_get(&table->kref);
 	INIT_WORK(&entry->del_work, free_gid_work);
 	entry->state = GID_TABLE_ENTRY_INVALID;
 	return entry;
@@ -443,7 +457,7 @@ static int add_modify_gid(struct ib_gid_table *table,
 	if (rdma_is_zero_gid(&attr->gid))
 		return 0;
 
-	entry = alloc_gid_entry(attr);
+	entry = alloc_gid_entry(table, attr);
 	if (!entry)
 		return -ENOMEM;
 
@@ -776,6 +790,7 @@ static struct ib_gid_table *alloc_gid_table(int sz)
 		return NULL;
 
 	table->sz = sz;
+	kref_init(&table->kref);
 
 	mutex_init(&table->lock);
 	rwlock_init(&table->rwlock);
@@ -790,6 +805,7 @@ static void release_gid_table(struct ib_device *device,
 	if (!table)
 		return;
 
+	mutex_lock(&table->lock);
 	for (i = 0; i < table->sz; i++) {
 		if (is_gid_entry_free(table->data_vec[i]))
 			continue;
@@ -799,9 +815,9 @@ static void release_gid_table(struct ib_device *device,
 			  dev_name(&device->dev), i,
 			  kref_read(&table->data_vec[i]->kref));
 	}
+	mutex_unlock(&table->lock);
 
-	mutex_destroy(&table->lock);
-	kfree(table);
+	kref_put(&table->kref, free_gid_table);
 }
 
 static void cleanup_gid_table_port(struct ib_device *ib_dev, u32 port,
-- 
2.50.1 (Apple Git-155)

