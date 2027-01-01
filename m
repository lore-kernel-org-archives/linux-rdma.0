Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786344;
	b=rFtX9faW5p9Q0admhV00KIcF7lXCCP7ASkzyrMvGLfqPBQZpF31sWnpxJS7yGwCf4qtW
	 Iny5fee2ZBGJtm75WMMPi+ic3r7tXCtJTfdMd5BIyk7H0q1Gs5yFc5tDc8uqNwWZItg9h
	 KyidJb8kQG3MhNepdrMR1MmAsVJxXTNTWsVIZGqmpUjbFI1JmZagME3ndtX+yYCybRAjk
	 EHq/8TEP+0ieR6biXsCohP63A9wt3kgo+Qnes1b27UXzZzuiYsagnOQ8RUManoFHjZa8/
	 FPLvqwBQ0B+bS0cqabDiyAJwhvXhoLrju2AYLrR1C9a5c2ZA8SW2dq/og+fZ3I5bRuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
	b=j15O9DEP8wIgueFzC80ihwzJfrNMG+4YuKbD0JJ53GottVokeWYFng6P4AUBqQ/j3EA2
	 m/4z2b6eNHdM9szX7EQJTs7a07Nnr1VwSYUTg3y5O/8BNk80tjgwqYEzb8lKJrVuejter
	 ap0tP9YGuuKWBupQ0LRLJuoVOEVOKwarGzsedYuS/gD+Gu+utHFbNoOLR80cp6wJ6rYhp
	 41dSqvkp5wztMGo3yRY9EC0Arx/LXF0JGN273NvR9vGXPBgRagTuGwgs+yz3wLCNG0k9I
	 cklA+XmHGwR4P8fZeeNz3A99kqG50t/KE87hYjK980lsnOanHKJYmufGmjq5lfG7m3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY+zC8gr;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AF8606A684
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97AF8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY+zC8gr
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so3872777b3a.2
        for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798786343; x=1799391143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
        b=iY+zC8grIeosrsTn/jublQbWLhzwr6JqfoV7nZJz+3KuKU113DZeYlyZsWYsmyLywI
         190LIaavxOQ8HjpC/z26rN3zoP4oe9QknW8281BSGSh2k1xDkazagEtAxMFQAb7VR5/w
         OR8wv/YUGbz4moRhhubZVbacDfq0vGsVtSV7bwyXgkoHYGZUZIzFaiWDU/ywVHCizmBq
         ymfGMDzPdUSE9v6/lbu+9uECdll5HBxpDC9USQuq150Oomr/9CLVqdSOCIMbsL9MN3B6
         QIOHATvgW4D3iJ+4v4ygpb5vL7oANqUbVD1bxLW5scXdOe1/jDjKmK9/DsdsbE+FEOhU
         KmUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798786343; x=1799391143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
        b=olNy9NHkSwIjp1XLj4OSkzBVNYcruTX2wSByipaWcEJuOyvNR1qbpi0OU1LVwVFTLp
         cNT2T42QGvePIukVJn9ADjNzku5wKmmMMTu6cBKlaMEoAqUfHPJNuOM3YnuazHYGHhsO
         2ACYwJh0I9FIH/DpBUxOXQbLPmHeCOdSkcIkuqMTXKsawqU/5Bz/alxUkXii8p3Oc7lU
         NsRNBw1DaxpebRfrQZoVAwLgL0/K/nWq4hFTVb0kg0TLV+cNqzSmavWVGfS336KGseJy
         X/4OX2IKcvLFS54N4s+Yj4JRvMJ4n6/8Ow06FGSsa86NJfS7ic1L0MkryNNrLkQJ3HPD
         vwVw==
X-Gm-Message-State: AB4q+uErhz6Y85+QIg2vLKsHU8AP6H/JSDjYIHH0OjkObmRQjL5EfqsZ
	NfE8Q3DDVjVydF2HGBItgVWHUd2+YpX5vhCe3jsu1nfFNZuNCKVnzMOs
X-Gm-Gg: AZFdTZfAedRHw0fl+XS1gEFSJvZE+6VSfeRv+PYGE92lCeFN6N9/6hoiSX/bvMSGIWR
	2oSILpTT9wO00jdQP0miT9GahHpXy8WTwWbsbLa7tDxn/qpt3IK8njCRF1ZT0kkCm7MEHA4S0Tg
	u/VASx4khyeHoefiN/TKULHuKnphqpK1Gx8eo+KcMmJaohccuXEKePVCqcw699nJrIm51JowkCB
	qJM5uw0gP56wCGiWsCfUdNjNVq6VouJowgydv0VvnnlftRUgtbNFDV3ffrDrjmBw1t3dhPj2Tfg
	9XTJFZASOUcpkS0NlenmZ5eSvPdfWQ5XvzXpQT/vYHTHzBsbIjhW6ipWitPHabR9wB58+qnactQ
	EMtesVLCyW4dpfZie/s8+27+pU71K/kDRtslZKbVLlDSq4wGPWORAW3HfEGX/xwMuwP1sG83e/B
	NiJPymHd2ny6258f8P5gyNPphy38FTlil4v0iLoENesWADiU32bUK2VRnUBB4rxZSwN9ZTGVJgc
	qMvZsfgLFOXURoGqpPeotVO+8Hsm1vQ2c1KtowW3Me5QctqrilWiLo4LaMhBa/tXelWNzmD44au
	528bf7PF5FEvir4mTSOmKW3n3mjk40zsM/2C/16g9T2t8HaF3G9bWLMNYg==
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr226225865ad.24.1798786342726;
        Thu, 31 Dec 2026 22:52:22 -0800 (PST)
Received: from ht3t-LOQ-15IRX10.. ([103.67.51.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm28532427b3a.43.2026.12.31.22.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:52:22 -0800 (PST)
From: Zay Yar Htet <zayy4699@gmail.com>
To: netdev@vger.kernel.org,
	alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH net] net/smc: fix NULL dereference during DELETE_LINK handling
Date: Fri,  1 Jan 2027 13:22:11 +0630
Message-ID: <20270101065211.22132-1-zayy4699@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A peer can send a DELETE_LINK request over the SMC-R link selected for
removal. smc_llc_process_srv_delete_link() gets the receiving link from
qentry->link and independently selects the deletion target by link ID.
Both pointers can refer to the same struct smc_link.

When smcr_link_clear() drops the final reference, __smcr_link_clear()
zeros the link, including its lgr pointer. If the group still has a
connection and one usable link, the handler transitions to SINGLE and
starts local ADD_LINK recovery through the original receiving link.
smc_llc_add_link_local() then dereferences link->lgr while initializing
the LLC header, causing a NULL pointer dereference.

After clearing the target, select a usable link from the group for the
recovery request. This avoids reusing the cleared receiving link and
preserves ADD_LINK recovery over the surviving path.

An unmodified, KASAN-enabled Linux 7.3.9 target panicked during a two-VM
SMC-Rv2/RXE test when an instrumented peer sent the crafted same-link
DELETE_LINK request. With this fix, the target survived the same request,
returned to SINGLE, and retained its connection. Normal link operations
and connection teardown were also tested without KASAN reports. The
crafted request required the instrumented peer; a stock peer was not
shown to generate it.

Fixes: 4dadd151b265 ("net/smc: enqueue local LLC messages")
Cc: stable@vger.kernel.org
Signed-off-by: Zay Yar Htet <zayy4699@gmail.com>
Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
---
 net/smc/smc_llc.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
index c9ccd84..741d663 100644
--- a/net/smc/smc_llc.c
+++ b/net/smc/smc_llc.c
@@ -1698,7 +1698,7 @@ void smc_llc_send_link_delete_all(struct smc_link_group *lgr, bool ord, u32 rsn)
 static void smc_llc_process_srv_delete_link(struct smc_link_group *lgr)
 {
 	struct smc_llc_msg_del_link *del_llc;
-	struct smc_link *lnk, *lnk_del;
+	struct smc_link *lnk, *lnk_del, *link;
 	struct smc_llc_qentry *qentry;
 	int active_links;
 	int i;
@@ -1755,8 +1755,10 @@ static void smc_llc_process_srv_delete_link(struct smc_link_group *lgr)
 	}
 
 	if (lgr->type == SMC_LGR_SINGLE && !list_empty(&lgr->list)) {
-		/* trigger setup of asymm alt link */
-		smc_llc_add_link_local(lnk);
+		/* trigger setup of asymm alt link over a surviving link */
+		link = smc_llc_usable_link(lgr);
+		if (link)
+			smc_llc_add_link_local(link);
 	}
 out:
 	up_write(&lgr->llc_conf_mutex);
-- 
2.43.0

