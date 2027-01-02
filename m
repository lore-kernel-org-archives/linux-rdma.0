Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798910300;
	b=r5qOj9u8dwTqe+K3FjAj7lSISucAb68QTJq5RM0M7c59OL3YyzZkX0AesIcNET+6sZ1G
	 JPMTGiWKOqZlSxksNYGtZL5L8pW1DUcFAHIiD+53cpBAoc97uQ49L7Gf2vfZoQwarTFFd
	 w62tIi+b9D0i3Jj+EVQMiRs7I5PPoK97xDw7jGLYPabjdT+9GJRjU2Qwqw6zUYM0ee9Ns
	 MVNe28dXcCHi8aexKFVP0BMLdOG0pi+TkX+wPoIUbspfHKg66s/xtsihLReCYwKV2hOJj
	 ab9jfmbdMiykwgTsZcN/GxZvXTE+UeZhv5bSNj3zcmYd862/TbF6Tenf3VcvAv2vasA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910300;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7pEUEbKLWkZRKv+6+QUIBy+ZSUoPW+t3dhKXquyeP4c=;
	b=tPYqNpjxMUrP05P6kcND0ipJkoszmFo4HmHiI/EwyZ+kQ8pjiHXrSnzEafZMdXEA77iX
	 5hz5LcNUPEW6TiRQqVAUgL8ycrx5wnk4iAQ/Ss2vdb7JPCONnsHLR2kpdPuT1B+Ot3pd3
	 FZgt/mcPwJpB0LCTgnGpCrDCeDHJNYU11V5CLiLH0vxP9ZOXnf+guwlEI35TYIU+HfKze
	 787x8uv416CL9RtaSVvyCqzISXinpCmD9W8ZNie42tGyxtNLE8pVWnC0KrnOEuDN81nkI
	 y9+t90bvvpqWcyAgt7feaB2YDJJYVGige3/6uSfdhdeWYQ1XW/D1B4IuXTiBvcm2WKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=btmlovlD;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98B1606A31F;
	Sat,  2 Jan 2027 17:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B98B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=btmlovlD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=7p
	EUEbKLWkZRKv+6+QUIBy+ZSUoPW+t3dhKXquyeP4c=; b=btmlovlDB01oKbIlYZ
	TOiEE3i4/sXZyP1ccTsQv2jhaMl4UqmDJVe+l+R8caViuX9Z6LtNEJJIIMQfkfFI
	zQbW2TQrwCpW6p3/X8oNQafw5m3lyRwrxFA04m4BS9KuyRvJAfVuyrLTvcWIxjUt
	7elSmv8DuF7FzRJvYdxFt0gW0=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnTyMzMTlrHm0oSw--.1417S2;
	Sun, 03 Jan 2027 01:17:40 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: cel@kernel.org
Cc: trondmy@kernel.org,
	anna@kernel.org,
	jlayton@kernel.org,
	neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	linux-nfs@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH] svcrdma: bound Read chunk allocations
Date: Sat,  2 Jan 2027 17:17:39 +0000
Message-Id: <20270102171739.991805-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDnTyMzMTlrHm0oSw--.1417S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF45CryrAw4fWF47Cr43Awb_yoWrKry8pF
	13KrWjyrZYyF1xKa4fKa1Fya1Yv3ZxtF4UJryDGasxAa4vgrn5Jay8Wa4jyw4fJrZxuF18
	XFsFgw13CFs8AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UEoGdUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BSCkGs5MTTtZgAA3K

The RPC/RDMA Read-list decoder allocates each distinct-position chunk with
capacity for every segment in the list. A peer can therefore trigger
quadratic retained memory and repeated position-list scans with a small
transport header, before the generic RPC layer validates credentials.

Sort decoded Read segments by position and original wire order, then allocate
each chunk for only its own segments. This preserves the existing chunk and
segment ordering while bounding retained chunk memory to linear in the Read
list size.

Fixes: 78147ca8b4a9 ("svcrdma: Add a \"parsed chunk list\" data structure")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: Baseline and patched KUnit allocator tests (3/3 each) at the default
        4 KiB and configured maximum 64 KiB request sizes; the affected
        xprtrdma directory is byte-identical between test source
        09a36f3815fa2b8b490d085bd52abe1817fe9b25 and target HEAD
        c912c0c963de8cfd561de2f7711a06eb3a623f6c; W=1 target object build;
        git apply --check and strict checkpatch. The harness calls
        pcl_alloc_read() directly and does not create an RDMA transport.
Reproduction material: https://gist.github.com/shaos26/d5ec75794c8db61f05b9e3afa78b489b

 net/sunrpc/xprtrdma/svc_rdma_pcl.c | 83 +++++++++++++++++++++++++++-----------
 1 file changed, 59 insertions(+), 24 deletions(-)

diff --git a/net/sunrpc/xprtrdma/svc_rdma_pcl.c b/net/sunrpc/xprtrdma/svc_rdma_pcl.c
index 8623722790f21..5d99b12e28c2e 100644
--- a/net/sunrpc/xprtrdma/svc_rdma_pcl.c
+++ b/net/sunrpc/xprtrdma/svc_rdma_pcl.c
@@ -5,6 +5,7 @@
 
 #include <linux/sunrpc/svc_rdma.h>
 #include <linux/sunrpc/rpc_rdma.h>
+#include <linux/sort.h>
 
 #include "xprt_rdma.h"
 #include <trace/events/rpcrdma.h>
@@ -40,16 +41,24 @@ static struct svc_rdma_chunk *pcl_alloc_chunk(u32 segcount, u32 position)
 	return chunk;
 }
 
-static struct svc_rdma_chunk *
-pcl_lookup_position(struct svc_rdma_pcl *pcl, u32 position)
+struct svc_rdma_read_segment {
+	u32	position;
+	u32	handle;
+	u32	length;
+	u32	order;
+	u64	offset;
+};
+
+static int pcl_read_segment_cmp(const void *a, const void *b)
 {
-	struct svc_rdma_chunk *pos;
+	const struct svc_rdma_read_segment *seg_a = a;
+	const struct svc_rdma_read_segment *seg_b = b;
 
-	pcl_for_each_chunk(pos, pcl) {
-		if (pos->ch_position == position)
-			return pos;
-	}
-	return NULL;
+	if (seg_a->position != seg_b->position)
+		return seg_a->position < seg_b->position ? -1 : 1;
+	if (seg_a->order != seg_b->order)
+		return seg_a->order < seg_b->order ? -1 : 1;
+	return 0;
 }
 
 static void pcl_insert_position(struct svc_rdma_pcl *pcl,
@@ -153,32 +162,58 @@ bool pcl_alloc_call(struct svc_rdma_recv_ctxt *rctxt, __be32 *p)
 bool pcl_alloc_read(struct svc_rdma_recv_ctxt *rctxt, __be32 *p)
 {
 	struct svc_rdma_pcl *pcl = &rctxt->rc_read_pcl;
-	unsigned int i, segcount = pcl->cl_count;
+	struct svc_rdma_read_segment *segments;
+	unsigned int i, j, nsegments = 0, segcount = pcl->cl_count;
 
 	pcl->cl_count = 0;
+	if (!segcount)
+		return true;
+
+	segments = kvmalloc_array(segcount, sizeof(*segments), GFP_KERNEL);
+	if (!segments)
+		return false;
+
 	for (i = 0; i < segcount; i++) {
-		struct svc_rdma_chunk *chunk;
-		u32 position, handle, length;
-		u64 offset;
+		struct svc_rdma_read_segment *segment = &segments[nsegments];
 
 		p++;	/* skip the list discriminator */
-		p = xdr_decode_read_segment(p, &position, &handle,
-					    &length, &offset);
-		if (position == 0)
+		p = xdr_decode_read_segment(p, &segment->position,
+					    &segment->handle, &segment->length,
+					    &segment->offset);
+		if (!segment->position)
 			continue;
 
-		chunk = pcl_lookup_position(pcl, position);
-		if (!chunk) {
-			chunk = pcl_alloc_chunk(segcount, position);
-			if (!chunk)
-				return false;
-			pcl_insert_position(pcl, chunk);
-		}
-
-		pcl_set_read_segment(rctxt, chunk, handle, length, offset);
+		segment->order = i;
+		nsegments++;
 	}
 
+	sort(segments, nsegments, sizeof(*segments), pcl_read_segment_cmp, NULL);
+	for (i = 0; i < nsegments; i = j) {
+		struct svc_rdma_read_segment *segment = &segments[i];
+		struct svc_rdma_chunk *chunk;
+
+		for (j = i + 1; j < nsegments; j++)
+			if (segments[j].position != segment->position)
+				break;
+
+		chunk = pcl_alloc_chunk(j - i, segment->position);
+		if (!chunk)
+			goto out_free_segments;
+
+		list_add_tail(&chunk->ch_list, &pcl->cl_chunks);
+		pcl->cl_count++;
+		for (; i < j; i++) {
+			segment = &segments[i];
+			pcl_set_read_segment(rctxt, chunk, segment->handle,
+					     segment->length, segment->offset);
+		}
+	}
+	kvfree(segments);
 	return true;
+
+out_free_segments:
+	kvfree(segments);
+	return false;
 }
 
 /**

