Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239968;
	b=CXBhbUlRMuMs2XrmnuiJUEziFaWvKd6r+8o5R7kVd4/Nkz21OoGYV64my8+ifm1bVEOI
	 fNFDC15GQB5f9JNK5BJuGBHxPOPcxGwTNzF4nnno8RqzNq7zSifDT2r29Z8yVJFHGLqTV
	 SZ5YWxA/xJ0Ic7TnRSmLexWyCb6r2ZgGS5ydWFQjMMaPnQntDQPDxOeK1CjKeth6qYe0n
	 bxUnko+0Jpv1RN+MoVmNQwnfKriD+oCwmVyiHm23SsaoCuiOMlUNgi+BYei+KjKG3Mpvs
	 qZ1A0eNfbtag1ffxs9sLNKzQfd/HgtVK8lwwadMR6nMN3BBrY67JYergjfesZn14AYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
	b=XytmA1Db7DreLPUtgbwbWhiQk5NwpK534WHc10a488MsScN/76iS1XOugvQYdLWnF3d7
	 jCT9WMEk8MI9NDCAKWTQkbL7lANjeTGT/8eptyvEpoqvJqobbAj24hhuxsXBRuHaDm5Rd
	 QhPTvuKHuVYyoaCQ5aIQTyKdU1BtRDs1AHXDOwfYaIM4rueaebKX1p4jtHYa9tNEWrupy
	 JATdkl/3CgRl7qXB/t4LYGg2ZbCFARG4RGQ8WTiCpdeULeY1Wk0L8s+jUh3w8HYRQdFaO
	 GfjYyBMImCgCc1O7NDvnPDSl1mj9JXWpHUKgyvnJrrYvOVLE3Sn6uhURPuDQcUSNqSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LeVCyfr1;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86507606A32D
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 19:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86507606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LeVCyfr1
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949680e6d83so1243722885a.3
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796239967; x=1796844767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
        b=LeVCyfr1JlGW9RqfYj5Ktb1yH6oERvaVSAGTsgDep+4XvqYAsOL8xppqbeThcJXifN
         LuMVFRjmeipCRvT1wtD8SJL79EZFs1EL+ssH4+jGqFo55+7gT7RhZO55d4yvaov/3NFq
         5kAr7dRxLsOjTv/eUfYaOhOGk/KjHVXPTxc/V6rImVhLzwX8gAC1yfelYxYskW/ORAJ4
         O/QAI/XCc/WiDkXPNS7BSizX/YlAJHqhCFOHg95sdsGR5heS6yasAT7nLjyn/nG8CWYU
         mMa8O59i25h/dXuiEwPx+F+jRZbSxEk9pSVhd8YBI+IbnO66W8q/J1tZouMO+JVBQuqN
         taJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239967; x=1796844767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o2lRt5mmts3OZZR4IFJyMbRs5czxlXd+yQRHV4OlKt8=;
        b=cJNGT3O3LoclnGjcNeIB+eg1cN0+hem1dJPj15v1fd8nJUNpM16cmCbDGKE2pZ27CM
         +MvglrRDE3Nrz+mmdCbpnsZ2hXIXt6BJdyPZWh2GoaABhp3GOdeuVaSwm77VCCrRw0Mp
         3j0Oz+MTHbv7QMFRjh9EzM29JwWa5spGmk+v2I8TB35zcWj+Xn6o9yA8x+49HSrddUbS
         wvbjtE4qG+AGMs5AQ19pBZGwz9LRikQoz6eJsZ8BMbaN3P1TNN8KtAnM6ICRpuL4mV8r
         NtwjercUr+woX2t5V0/cBi9pf5nXnAxK2xnhy3iQ7pzRlxeGAVGcjGgzBrsgKac+XMoi
         IlbQ==
X-Forwarded-Encrypted: i=1; AL+hErFjdaq0JPmfl6BHu7bdXTDZ09iXEy9TKKXC8ccxNWZW+acdirPpQTaies+p0vOIg70efuEMj0lZP7XV@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ny8qDImesly/f8T8pv9DNC0aPyF/fFA5N1h7FJZanD+lClfzo
	bRQv37B4o/oDUIkeFPwc8KNyh2uBQmhfy3AYi8nEyeq/YaxqakjZ+tvAz2qyr+FDgwY=
X-Gm-Gg: AZFdTZdMxjhDdn1NeoSXFBffhPywMeDxM7gOF+2qPl3TRM0VqFX3nwiKBM5xQJoiERh
	ElfBDxsLSMVlpE1MrLejwshTavofv/2fLiXDUOy+vm9CAjRZkIlpaE0WeOL5M9Chm9MpLFXABiG
	obbJZyjJpqnu+XSHxrZE3Prrbte9TvBUyI4WgTYOLIMkagw7fcQLgPWJ8uAObg2iX1ILXaqSNT0
	6hRX5+ldK6tn7s0JHwOvn4KmR3xm6A2tme78qdvLeRlBzVeihTy5+NzUo4U43d8pHBMvLtbTZsJ
	8MDUJ0b8mIPAKeS///ROY+llWCOGU9Ecpr5caD9adkct2Hfk2bL7jAd0cr6u4j2dtL6OCuL6r5w
	FgKVsqXiU/32I6vY2EsUyxk1IwGcCggCxY/1ZIQxcXMh3xyD4hhH6tnaOh9PgpX+EJ6FBniXAEE
	mauxr+fUxowYTfpLeGFRzekq02ZCQN6lC87gjr+1jKCQ6DL9LTf59xqT7yE8c8Dn+uHF6OZbwmb
	IMqhTOx48uUlqpBuuUS1j4J0CofjkIpDbz+EPkjtXGasPJ5UQEy8DFYT6311DNlMzT7c0fsqQS9
	O++Y1T/ahCbiRaBCj2ejLGoGCmCMzSC1CDoCniVK7YFwRFwrrK5njJfxydFrUmnxNraYggT7Ipw
	z
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr7322622785a.70.1796239967520;
        Wed, 02 Dec 2026 11:32:47 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3164978685a.11.2026.12.02.11.32.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:32:47 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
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
Subject: Re: [PATCH net] net/smc: abort old connection when peer reuses RMB element
Date: Wed,  2 Dec 2026 14:32:46 -0500
Message-ID: <20261202193246.88423-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bc163edd-c8e2-4fb9-97c6-1a903b47089f@linux.ibm.com>
References: <bc163edd-c8e2-4fb9-97c6-1a903b47089f@linux.ibm.com>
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

On Wed, Dec 02, 2026 at 11:14:33AM +0530, Mahanta Jambigi wrote:
> This patch is merged into net-next tree.

Thanks. I took another look now that 34d30f9e1f2d is in net-next. The
reuse still reproduces there: with a peer that repeats the first RMB in
a second ACCEPT and CONFIRM, both old sockets still sent data. From
reading the code, I didn't find a safe small async version, since
abort_work takes the old socket's lock while close can hold it and wait
for the work, so I'm going to leave this one with you.

Andrew
