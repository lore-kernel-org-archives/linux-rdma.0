Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044555;
	b=SJ5V9P5AeLAwfGK3XRSY4FUbAZe8fCcoV3DA0vFfQvPbIVCSnDjNfHxde/yGyI/VXN1c
	 SXJKko/B38q3C1bFU9nTTqumhdS1s43peT8na6oQ2hhiCW1SQwycRa+IrUjN8YzHq+x3G
	 Y0eYGqRC9ZOps0xoBquq3BRT3+21QjuB7JUvB9bJg9QF9THk5T2iZLdBcVRnfTD0m1GiR
	 sDp/Q5AB3T+r3u1eoqqxhfhDomL/QPelPioDApvfVM4etAXMesN1CbUa/HWMyC7dAUN0Y
	 d38n7/PKrfIm4teVbwIPAOSB3aapYSMK/upriHWw/EbqtLHzdr3tmJifFiggCUsOHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O66PeBSm+iwUCTeXO0GOgveqYkPVo8gqRTxKoFKY+A8=;
	b=OY4yAzClJLJza63YlDcd23p0GTbKaPAWSvtL1ePd5eva9Sro4oo76/lFhWMcm5VAM3IZ
	 auTPkhPGyUq0AafRTY15gXqOnR6C/Rj5/si2mYMZW/B8c+9+F3OIPBOpjvBKhxj4LCrua
	 F2C1EVHy7isUHjmvyqZ4VQmBT0okjCuOuKuXeaI/3icEGoj3QfzqYp1q42MOkv+Y8ia8b
	 X83uhdLA3SX7eCEwjYg6PL/JiR1CAo1hxgnGHtKU0pLhZJ2liAmPpX1QiJpOaAqPTEnUU
	 Woq3LuK6P+jZaewieZTtzCt24Ub02Ad3+g9R3L5ZjKB5m61WxUsoQLoGNHgNAi2R0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k5QBC4Ld;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B51606A332
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 13:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B51606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k5QBC4Ld
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5361e313e63so147698861cf.3
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 05:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796044554; x=1796649354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O66PeBSm+iwUCTeXO0GOgveqYkPVo8gqRTxKoFKY+A8=;
        b=k5QBC4LdT6ydJFQFyZUxwEa1NHr3rx1eTB80puLHXYT9S+BcMsqGJNoBTCvX4IR9eR
         ZiTT+Qf1vqb0pckBYgk6uhyXhymineW8FSZXdXLHSwS4TLOQyXhdaqbT+y4mXgOQ/zSl
         iZLj0OsDq+saWlQ1RT9lz588O4/dV8z/yxnqmZjvlL+UIq7TMAiw88VH2DM4fIWVcbLZ
         GTXWhAbB7ljACH21bq53tkY/ImDNvv9bUHTbTlhvTVkbUJ8blEWpvcGw09mjI2fbJy4i
         gJlZyCh97OEMSa04i1y1Z3hmiY4r4BZERlIzFVUiDSDu2fqLoVli8gB+nf3qDmXEfhkB
         3sjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044554; x=1796649354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O66PeBSm+iwUCTeXO0GOgveqYkPVo8gqRTxKoFKY+A8=;
        b=XOO8K0MNKn5wzDQiTl3aW/CMsFh9TvzsqOQ7HzHft9NYkjBXpuc01grZknSzJBxYDZ
         7EPcMxjqdfF+RTvi3hEgaP4eIlFabDSJhTGfEyYXC8qTh3QwoDYpp5rIv4MryH2bw/mx
         6xA489my61icdfV/fdWG/M8NM0zWj96mjYAjC56uzogOPE/9P0JWtyknI88j+qE4FEbV
         3JofrjDqpykeNFaLF3uTinv3LxHaLkgoCoUQiFTgmDSW58qL8TGxQDMp4HllKU2nqWLH
         6bO1iKcKPBG9ClH4IWxGcXiphufeboJqQj0LQTGedhNOunkgU/voq7mctsqv7eFZqzbJ
         m1pw==
X-Forwarded-Encrypted: i=1; AL+hErHGXu9s4yzU6pSw3wxz/SkVNo0cz8SShWl7VMwgV3dARkKTXjyhKsrE+ZcCsBjDcoMxbge/fFKPBrTE@vger.kernel.org
X-Gm-Message-State: APuU4Z8AdWPj492HqdLsoCZ5jvoeDZV7koZeK6+7gUA8fEEs2TqoNVPK
	+thtDa5chKcSLuiTDOTfjZQtyXKZMKWLYMmM1SRMUWSiOZwa7aeO0NAI3NTIw3i+IQ2oihxeCG1
	gudo1NC4NIw==
X-Gm-Gg: AZFdTZdMUjZtabpKaqPxshL9xKvxCpIHdNeNojGc5/WunytIaLBCACjSJbagGEO/1Gt
	xDBMl1USTcJXl/6JCni/MvTq1rlj593ptwsvI7eTRnaB4BgOWZMrjy6fnegXsxAMqdYoyPESSd4
	CdUv/p34lV/MRD/pQgkoJJGBMrYdWSE87V/XpkXScd3GSGXZMog3ORC0MX16+Ti6uFwHYCAr2zL
	UYmoqj8/NEEObOndayILGGOhb3Sva3cXuMPA8sC9xh1OYQtygpmtO0rXupG0n1wnEFY11Tz2b+J
	gp2O90P+I1OTWN3LidB8VlZETRCVedUPZCwpWPmkrzlVMA4fcZ9epft9uag2MIOIawtZFZZZeDp
	1vNjFDB1nb4WqVChWqgYEQGnQGgtDxFjwUWVu3Qj9kcB2V9xsmeudUS7lLPtv6dBGHW4NXB33k3
	gzFkcft79DgewR8yjBSEjc1pJUP133yIaV2JsNxu27UfBLbR7n71NVvZUF/Yj18KMJrhYM9VkcT
	PAFSmU2wdQVy+IE2nA2zb7NCZxcUUlG3a657+V00zNdB4Ft6KlGKMQ2lWSOw8/wdIBsj2bcKJ89
	3dYaND7XxjEj7MRDgSKOP12r8hMdia7+wkcyswb0j6tsZRXbtD2dsRexoFNc2PmNMxHlF+L20Er
	07D+vkaC3Z0TBrGUqusa81Zk=
X-Received: by 2002:a05:622a:2297:b0:535:a5fb:6446 with SMTP id d75a77b69052e-55dcd66266bmr235145961cf.64.1796044554204;
        Mon, 30 Nov 2026 05:15:54 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884b5e9sm283814781cf.18.2026.11.30.05.15.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 05:15:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Dust Li <dust.li@linux.alibaba.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net/smc: cap ADD LINK v2 rkeys to the receive limit
Date: Mon, 30 Nov 2026 08:15:49 -0500
Message-ID: <20261130131549.25764-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awzd3U0ESwkeze_F@linux.alibaba.com>
References: <20261128191730.30196-1-bugs@stellman-greene.com> <awzd3U0ESwkeze_F@linux.alibaba.com>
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

On Mon, Nov 30, 2026 at 10:22:21AM +0800, Dust Li wrote:
> How did you force the connection to 508? Connections in a link group
> are supposed to be limited to 255. Did you modified the kernel?
>
> If this comes from a malicious/non-compliant peer bypassing the 255
> limit, we should look closely at the receive path.

Yes, I modified the kernel for that test. A test-only change set the
count to 508 inside smc_llc_fill_ext_v2() and reused one real RMB for
the extra entries, so it shows what the writer does with that count.
It wasn't 508 real connections, and no peer sent anything unusual.

From reading the code, the 255 limit is only enforced for the server
role. smc_conn_create() skips the max_conns and rtoken bitmap check
for a client link group, and smc_rtoken_add() reuses a slot when the
peer repeats an RMB rkey and address. I haven't actually run a case
where a peer gets a client link group past 255, though, so I can't
say for sure it's reachable.

If you'd rather fix this on the receive side or when the connection
is created, I'm happy to rework the patch that way.

Andrew
