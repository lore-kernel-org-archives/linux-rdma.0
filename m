Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226545;
	b=wEOFTjcbKWg6uDxiaPX4TV0ijneh7ZM1MKYRzIRGTeq7J8ORhTSPv/uaylBEVM0Mkg9n
	 jA/QGx7LjArEVELPJ2qhSCC/Y43FxbqEovc16zTLECzY422oMXEAvA5so47O/IgirSklJ
	 snen9hnvg5weyOA3VKAPTcLq1U40ZDkjt2E2+VSyrQhdOVaeuIkec6wshkga3rMqSM0+C
	 I57lwiGodHwknn7MXISNZzGuEJi+M5O0nI0mzCTVL1gp7oj0NC9jxH9RGXPi2cz+MHeLy
	 /6sB684mHZUsOKizOwCFz8Qrncbbj2i3Nsj1xLtop1kVkDNK/Efq6NYBsGT9gUAuDsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
	b=B1Z6znYrXBjSnsVl3/oyAVP7xBSv7gbh9rcGoC8o6cEKtS7O4x6daiT+xcQaFm5EKDd+
	 P8tcLBA807mchOYH+zRwKgEQ43clNFHE40dZ2O8gA5EhyF19zj9mlC/4QymLP2ondBFlV
	 qDyLiWtz6BGmYMqzXP7Ek05biUNsgL2Vy0o2NQTHNPvmNRjLYuOsufg3+7mzoFKOrry93
	 73xTQfR/irv3WJEmoyh6X6wAJtesNahm3guWzNJkanc/yVrlhEfXboFU0FlbfbpBi0dx1
	 td0ApeW0qHPnMB+jQzalnAkH6mLgV/hn5SkXm51PuxtL4DMSBC5hSWr6+Qpn2bdFFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JmaWZGUc;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4DB606A323
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 15:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4DB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JmaWZGUc
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9214b9e4d74so74648526d6.1
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 07:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796226539; x=1796831339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
        b=JmaWZGUcAoJzBSxEC8JQ/go3sh2Tn4oPiJF+ZAYnZQ9aWor38oU6uo4Gd5QnlB37YE
         UEBe33Pn8Y8/LusCfcsLaINQRg0ECExvrFgy/rVY3N96YyibNtlEjszR3bb0lv1uGV99
         MKn+d68NWsCcYN6ecS2x6A3UpgCTmXMYKaMlKDAd6pWrI3kVaPvP34m7XX0cq0nNXc+M
         y7zzhG8AnDnyKFhoP4OuH28VKe0euCh010RI7Wdb5gS6G6SFyqyOGkhrvGtj6PUZTT6S
         gosjIT1RjhRmAlCDrtJWznJ9N8NpdFlcr7kBoYOBRm5jlaj/jakBPHdbdm5esIQszFmH
         5EAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226539; x=1796831339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
        b=s8cQOTWjWLOdkqbh1Sf/dh5wt2+rPRmwI3XXkNQy62al2qRnBC0Eywzw+qW64cWV/i
         qh2lIDV1xOeHntRXC7DwImjlQgJBq1SBmWc6ZXOMnzO+ooN0YkZ4+F7lQxfMhEJI/lpE
         vo4P3BD+FmBlLI8XNbp8au5H3RhTw4eVPmB6YI5etIyUPVFgCPbdHRGWR5uvy0B3Ke/5
         s157fdna2bI/3A/aLFIEyKKcIebcYA+HOEEH07+6J4JjwWWM6nHbpH++n2hmotj/guOm
         XkKRRF2zM2ZeKV7WJFB4PmREP4jgbDMQdAsluHKkQ/y4r5OGF7DAUsRzsgXXuior16LQ
         3fmw==
X-Forwarded-Encrypted: i=1; AL+hErGoxo0aOkvZceKlE6p+aLMc0kvKDqbx6AfU9OalpkxIKQ9qGksoRLYwDJ3yHujjd6nQ8i5VTNc+dAId@vger.kernel.org
X-Gm-Message-State: APuU4Z+JftDYpCsjcQaE+V39AW1e1aQh2pfFIRF+y03T6mGW/V24A8/d
	byGfqIgakRE+aOr3uCmXCWzcvmjXMKKVYnPervXw0KFfvy4DLVDnZ8t1R9fGi59PtBk=
X-Gm-Gg: AZFdTZdKiyXL2ZkTqj67Ft1I9ALskqDuZXw7+rOS7J2Zttjj65+nG7pZvMtsbTnsYx/
	O+jQrU++OOaGo90R2aIT5+cwS1dgOUCzhsWMNdRshRzQ59OF8Jx1dbb4It/+Ck1b5soVVkoZ09d
	RSZjHXfxX6fHGf8+D9WmtQtCsT7QMTtFm7A2p2TpaYo+h4CTbeVkRmRfZCiMfPc5rX4ZtwJFa97
	KJrQAwXn5BnzyvPToQurQ7ZwKSCCu8TLO1a2ZpY0p2DVdRsss56UQhzF3eQ7xYiI8Cb3i5r5IUX
	lGWrLp67G00JZwFsJE8XsstkpkbGtMNjJ7xc9aJinIbRVYBdKVszGTgwTGVI1oMdAMMXfLwk6UW
	dTZ76Mz4iCRQZHgRlNJE5jSGEGwWXi3l5x/bP8HguNjC/rNMsANb3JVRKd6PhVXDfECiSzF/H3K
	iSN9cOMh0DY+7Q97x8hm9sy18vwCGcUFnUL5BG6BaPqxta6rhOs8QBjFluMdEoZulT5d7O2Fxhk
	yjwJM4JPGYENjrc5D+QeM2toxVPPjCJQ4AGKAeFbqcKIp2F1YuwAZGmpxa1yfz7k0nPgYnp6zzQ
	cSmMs6Gz8Z3nUxP674H3DFO/bvB3QqEy8WPu3RoIYh8CK5Q50VI59QrzvXC+/b/oYLmL9hCFAYy
	S
X-Received: by 2002:a05:6214:2b9b:b0:921:7c97:3f9d with SMTP id 6a1803df08f44-9217c974c0dmr442496426d6.15.1796226539122;
        Wed, 02 Dec 2026 07:48:59 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm351960416d6.39.2026.12.02.07.48.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 07:48:58 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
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
Date: Wed,  2 Dec 2026 10:48:57 -0500
Message-ID: <20261202154857.41011-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1d42a8f1-bab2-47be-9a70-4ae63b9d7f8b@linux.ibm.com>
References: <20261128191730.30196-1-bugs@stellman-greene.com> <d4a8844e-9c1c-48c9-969c-f03696ace29a@linux.ibm.com> <20261201213155.65668-1-bugs@stellman-greene.com> <aw903Y4iowWYuz9G@linux.alibaba.com> <1d42a8f1-bab2-47be-9a70-4ae63b9d7f8b@linux.ibm.com>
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

On Wed, Dec 02, 2026 at 12:28:34PM +0530, Mahanta Jambigi wrote:
> So please drop the bound, Andrew.

Will do. Thanks, Dust and Mahanta, for working through it with me. I'm
dropping this patch.

Andrew
