Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603742;
	b=fNXdnTNFL6mN3AXXuwCf/8FlGP6dU8tFkEJ4HZJ0SDZ+jQ3kTzo6JufCI+eIcr3cPSX3
	 xthMw20aF+T4cCtHHvg1ZY+v4vwbrE2iEHP5S+qSWmIFpl/ceMofzRySFupeDN7NuRFsd
	 PyiIdsh95pVozbKxBKFN8xIU+e4DXWTl25wk1eZ3EknhlURlDoYg9up5NOx2Zo0Ae76BJ
	 EvKVrZVr+NIrAN9hc+Ivq8dFsakGKHXBiG8B2TLRsC38OL38woDjS+ICxyDgGGccLzlo/
	 xEcbBOQoGqVOkjsbx4NE2ZI1UDFrnbxE2fencSZ1wnAa5DUFOVIPg1z8G2/AVe9K7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
	b=ja+SKcDyPZ89Tyvdt46hbT+96DpsK6veVgXt1FX02oAZt4sIjRIofCSNJSHmg3kTrmXh
	 MHAb8vcKkYsYyIQj6P2kV2yUt/T8rEdmy2mXlNb9/ClpMorzdA7mNHcjB9eu3AWmkDyOh
	 n8cddE5SOJaFH2ThiMIqS0elmilbuDWfzBkQrSovNTzblnfu+m0sRFyIlPUPdbQm3ouyP
	 0ba+Tgad2EocoqY+xFmi+stX3n/gpFQ9B5MHdqkzEUM/Y7kSUqJdKo4gqzNhxIG2n1C7v
	 SnLFxwo5mnCVulxprCreKmLdF6CV66CMBudZgCSYOLVt1RULP0kQ5A1CIlTPkmfEhkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUyosTZb;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FF8606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 04:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUyosTZb
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so3311541b3a.2
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 20:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603741; x=1799208541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
        b=uUyosTZbznUu/4QIvNbghXQEkrKEM12twAbis6mV/nKcDCssG/eOkmZ/Y15kuXu3Ws
         rNYGRHkybJ8aHVDyYTguWKGtz8Yu7dHTh6i5nMP5WK1zl96BoFQNI087HLUI4cMEDpqE
         t4L0bHE7y07RRIyeDYP52afOg/DRgnBq9aVL2bYjc61HFFAxJ6Nfrsk8vIVPzD6wNA71
         R1R2ClmSkMHUMkdgUuk3NXj3s5MU4Ipd4jbCHqLj/P1umkaWPzvEmfxzE1hhwZfTAeIS
         Vlx3JFFp13dIr8q5le6yQxn5HBMdrsgLIU+8jDQFTU7pILj8Pidqk1kza9CdU7pZr67X
         ZA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603741; x=1799208541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
        b=tePTey/giCA4pJR5nPpE1GAWcBrBXALsiuBuXcK3zHePhAdegm5p1Hq/Nwo3oF7jEQ
         M6UDLY7vPSuzY2NAfJpuvKBiQBt5Ao/CT7s4vZ3Kr5xDbJN5oUfWwGkkzccKDEeCJ4Bs
         nfRb2o8pemqyilfmM4AYnanewkijI0wxi9hkspOprqJaaYb3k5igrAeL9DCH/TIbC6Go
         TQhploWls9rxgDqJtPoehGk0/32Rha1q03QeU/8r0ahOUmYSob2FpCIF/eTp0jpPM3zV
         IbHVTQoLO0/ollS9Yo0d+lwiO3pqQb63gwO40sHpGYA1LikhF/O7b16PNqa9zsyVQVUJ
         5nLg==
X-Forwarded-Encrypted: i=1; AL+hErHoTV1grG1QgxcqGn9DaAkYH+dHhN1rftJJ/Fd9qArMpJ9iEW23eCKX1NmfNZ0gtuNJKt8O5z+/VOWO@vger.kernel.org
X-Gm-Message-State: AB4q+uGj/70mRYfRhJnlb+nDteH6Fis5J5BXVgBhhpyRCNEoLXTg36g5
	k2xqc+LwJGUxznwGYxaBq+vJ45oeNaao5XF8ddOFA4LGTIES6bSPVLWB
X-Gm-Gg: AZFdTZdDj1kSbZenPijktDxAbAolCKAlWmQfyC7AFSGLqFTgJhYSRlf7wes3CfMj5X5
	daiwt6ITa44mndXDxIaPGNynbKi35XstJDzXFq8UKlKhdYyZySwG4eWNNCW8cHpkIZwgj4WAwF+
	S6XPATe8q+FANuM3CIxKiZKlXut0S/E0pSou04TIiHYkWP560Gr7gU5ciZSVaNnxiCti1ybfIMp
	epbnLGk1rkjyuPKJEMsjWfF7XciNVCKdh6/pS2k6Ki0+KRymg1xh/rdrg7Da9rH5ckjuJ0mgm+x
	xrGrRSTFaaQ1MG3oLUpPEEY/++cV6GJ0bgvfq7AG6NnSVl4knCPekdiT+3q46orDUak+oiBLs7j
	vGHCeIUpsXqP6mX1h4O/0g4jhZisKrDPPt2m3EN61y2iaDi+vDZRdSYIGZw8qp+msqaBj7J8LlA
	yyPpOvY3ajPVTIfz8Vylk9+VTbOmWJnbMgQg231ZypmXA9exzjwuweV3gZVgzs8eDSvf38QNX1U
	6FdjzuncsIhhmHR8oBNJCKWeeWe5uKnGesK3+bH5eJ4wstvr0nSVCTY5zbkGdNB40GIz7tBs/iC
	f2jM8Tuek6bR42wyoGL5sWD8xfoqBWCuTMEyPdQGfb1iiaR/zwO61CtChKiwW1RckgrDjbgIVUt
	7vQCMSHIv5OEObs9617KvE9hvuK53C1Zsgw==
X-Received: by 2002:a05:6a00:9502:b0:8f2:36af:c334 with SMTP id d2e1a72fcca58-8f274dfdb14mr18974430b3a.36.1798603740914;
        Tue, 29 Dec 2026 20:09:00 -0800 (PST)
Received: from arch ([2409:40f2:314e:621b:47ef:6dc2:4eb6:db13])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm24149471b3a.21.2026.12.29.20.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:09:00 -0800 (PST)
From: Kritharth Shetty <kritharth26@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org
Subject: Re: [BUG] nvme-rdma: device removal hangs while a queue is connecting
Date: Wed, 30 Dec 2026 09:38:43 +0530
Message-ID: <20261230040843.14383-1-kritharth26@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-289029@kernel.org>
References: <20261226140756.1128919-1-kritharth26@gmail.com> <sashiko-outbox-289029@kernel.org>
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

> - [High] nvme-rdma: iWARP deadlock destroying QP under handler_mutex
>   before cm_id
> - [Medium] nvme-rdma: DEVICE_REMOVAL overwrite races cm_error and causes
>   shared-CQ UAF
> - [Medium] nvme-rdma: holding handler_mutex across IB teardown stalls CM
>   workqueues

This was a bug report with a diff for discussion, not a patch submission,
so I will add the Signed-off-by and Fixes tags when I send a real patch.

The points about the diff look valid to me, except that I don't see how
siw can still be in SIW_EPSTATE_CONNECTING there. handler_mutex should not
be held while the QP is destroyed, and cm_error should not be overwritten
once the connection is established. I will fix both if this approach is
the preferred one.

I also tried siw. The hang happens there too on unmodified 7.4-rc6: the
removal was still blocked after 60 s (1 run). With the diff, removal
finished, but only after about 8 s (1 run). I did not see a deadlock.

I would still like to know which direction the maintainers prefer before
sending a patch.

An AI assistant (Claude) did this analysis, ran the tests and drafted
this reply.

Thanks,
Kritharth
