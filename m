Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739765;
	b=DME3xLS+CRTjU0UU/YRJHy7xQdwM0SmeWk8ZnXH1MGwLDxDFhTHHkwRBUAW+PmPH3U3b
	 NKw8xEfJgeTZhOkPoUbiVmwWJpsXXck0no6MztXzUhoAcYNfVR/kK2DBxfu42Iw6g4T1p
	 0HgVOGlcFiz7VMMm8ztxzkbDeDWEyQDnxvtipFK02v0mJ0V9ZzVzDUvY1OYix3cgg2OLo
	 kEK171ZAJLE4t468SdjXDi0N92M/i7A62k8c8HbiFigEHkHe6Ll83IT6IvxYkG4WtzUVM
	 Tx4QlSaVCuRw+ld6yTbZS54ZJy/uo5IED+fAkcWJ4HUsiwyylQImlguRcgJgs4zPf4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
	b=RzlRgMFNRyCuX3lC3EjRQjNZnD2CXEGPZXhZ/aLeEdJPZ2yFai9GpDBLEB3R3Fnlx7uA
	 8MZfrasXk+763nu54Rtw7yDpIjt/Ptg214b8M9GQTWvVUrGSea2ZBv3B/uE0PHflsbPro
	 jF19QI4kGpFfemFsB37HPgBDUkh6XbcdTtbxQiTcf2BpZ6xHF/GzBgiyl2vUTqoP/Hn26
	 kq5bvrINfT59CXmm7EDTd2jzdajdJNBCId44DbLgTus9Ht0kenxyD7yx4Cr7FQCu9h76R
	 w26Gjd9ZCImZAlkWpHJ3XZcwKp7v+fb6inys4uQLoei1OzfZJIsrjgIyyQnE7l1kPAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkzLiPWI;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3798E606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 14:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3798E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkzLiPWI
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1993715f8f.2
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 06:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739763; x=1797344563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
        b=GkzLiPWIGGjPJiLrKQJhOrgzbhIw0BYpzrTDWpeua5jtl35uKZ2wkckliBurxswTdy
         IfDsznDvnmD9QLfdf4B9fEdTJqU7T5D5KsRjYSS0iB6kd8OWus4rBecyUTICQFnwxGFX
         /6YXI4AnXLFlKuaYpSKah/CtTs9TBI3pklnVZyBB5CUmfYfqK88Iz7EDM/l/9CjU41hf
         eN5B1H+2FLI7qYODGRy92wdrEXd9+1oEoW0a2ED4M+exUBs6wnAqMFxFKbfiOYzDmbHK
         WzZ9NIVcL7CxtkiEeM0zlbGdJL0dzxRCBNoKuIhn604eYQJth3QM7Vl/y/C7fAxJdVZi
         tj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739763; x=1797344563;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
        b=eTF4a959TI20xjkkIJA2L1Awifg0TGjePpztz6QG03hPZmArm8/c+9e8pJD7YHAg4q
         8+bsqIvy5KlOmthzRysSupfadDhtN+cT+mAE9lGCoLcROfmg9LW1qREe1x0KtKWkEozl
         ChzZp0L+v1VY8QNMhTKL6h7jHmgc89GnddJPU8GN06N6Oa+0fXBT0XAXO/Om5h1VJL7T
         IGFyZiAyFp9jrTScaV3FtY4LjHGVDLcu0uPi1bmjO3oADozHSjdbOTm24NGqp4L+zcAL
         dXf6dCqQ0ewgGpEBsHHiPDFrjDyPFRmDpxSrxpLGI++yiHSPYAE8TMDdqyL+K3lwCPmg
         EfmA==
X-Forwarded-Encrypted: i=1; AL+hErGKcL6LNk9t9lcZyKxF5C/STtHHV8gu34ghiGs3a9PAsvNtiv8QYhQG2vElOkUJIVojALlJQHBMaC67@vger.kernel.org
X-Gm-Message-State: APuU4Z/RkVTbnmh21XiBHv/WYE5Nwn0HPwveA326a2cKTFoydVMoqtsW
	kPgl5wb6MVVgjGJnhC88zBwyMYszM1i/X7y2+umRXfehotLrGT4jZfoT
X-Gm-Gg: AZFdTZeD5TisLw2GzC3ZohaTomJIxteAIfqlyCMYgVPiK5sBw/5StVllPqGGQijaHEe
	5sRY0pzIF77t1Kq0ji5Nfny/DpeWD5/PhKObeRC4fRkZhmsb/K0DJrFQOpYheW5jbxBOp+cB9Fy
	3tQoqlXvrfFp9i7YBaHGQC7fv1mZeOPY+Uxr+LWV3jgSF+uTozylgUpbvM/de75MnBeC7Hmy2va
	ovye3rFnQ95PMreNnYh4zMNM3nTgs0FIfJrSCQJsTRuUWGWLXTtkmkqmfls5dxXoNUq/aQItzCf
	Zc9ZOOJrwr4TTbVX1Fs3+VTOokNGU2mtmYfmAWG4sKB+RcK2mxNSISsnU+FMHqW8mWCfHetmhLM
	0aZ1VJqzQGl2amIqcLubHlymP1x9LfPNTA6juXf3u+yRBQ23Fz/LRsifFFB7A3L+29T0zraktCv
	XQO0W+IvAN0MKSRE9Z85bfR/QcUTOv1aqeZh3bvUS6cLtEQjMi6ktlwgCbgxvSM/svyQbtCDUYB
	/bBl7JWXTs56NbuTPdRwc1XQWTu3wPwdRVG03HX1ySbpywEQbhQsLTWORUDObxMAjqG8d2VGPBp
	Lvt4ENLh7l3zQP0w0ZLwClejfQ==
X-Received: by 2002:a05:600c:3b28:b0:4bc:3ef:fddc with SMTP id 5b1f17b1804b1-4bc03effecemr93847155e9.11.1796739763336;
        Tue, 08 Dec 2026 06:22:43 -0800 (PST)
Received: from metepc ([46.197.185.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm32088282f8f.52.2026.12.08.06.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:22:42 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
Subject: [PATCH] skbuff: annotate skb_peek() with READ_ONCE()
Date: Tue,  8 Dec 2026 17:22:23 +0300
Message-ID: <20261208142225.866279-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skb_peek() reads list_->next without READ_ONCE(), but skb_queue_tail()
and other queue writers update this field under the queue spinlock using
WRITE_ONCE() (via __skb_insert()). Callers of skb_peek() that don't
hold the queue lock race with these writers.

This was reported by KCSAN in the rxe driver where rxe_resp_queue_pkt()
calls skb_queue_tail() on qp->req_pkts while get_req() calls
skb_peek() on the same queue without locking:

  BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail

  write to 0xffff88810cc353b8 of 8 bytes by task 578 on cpu 0:
   __skb_insert include/linux/skbuff.h:2325
   skb_queue_tail+0x80/0xa0 net/core/skbuff.c:4128
   rxe_resp_queue_pkt+0x3e/0x70 drivers/infiniband/sw/rxe/rxe_resp.c:53

  read to 0xffff88810cc353b8 of 8 bytes by task 65 on cpu 1:
   skb_peek include/linux/skbuff.h:2179
   get_req drivers/infiniband/sw/rxe/rxe_resp.c:62
   rxe_receiver+0x140/0x11a0 drivers/infiniband/sw/rxe/rxe_resp.c:1602

Add READ_ONCE() to skb_peek() to match skb_peek_tail() which already
uses READ_ONCE() for the same reason.

Fixes: d7d16a89350a ("net: add skb_queue_empty_lockless()")
Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=96410bbea3c2f06f292f
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 include/linux/skbuff.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index a3ff380d43f0..dcf6c81585ee 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2176,7 +2176,7 @@ static inline struct sk_buff *skb_unshare(struct sk_buff *skb,
  */
 static inline struct sk_buff *skb_peek(const struct sk_buff_head *list_)
 {
-	struct sk_buff *skb = list_->next;
+	struct sk_buff *skb = READ_ONCE(list_->next);
 
 	if (skb == (struct sk_buff *)list_)
 		skb = NULL;
-- 
2.56.1

