Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105863;
	b=ftX1S2MF3+pxQIT01wEndGHxLPettuXkNU1UOOUGBgenv+DWJvNTgGottlQZbgVf5sUh
	 DvT/KAMCCAwZ21KAWGNUo4dPR32y4oDsq5M5DTHlp9AsyRqGE5Hp39NYwBu943Ad7P6D8
	 ooCnueGOF1fq/palsj4KxQXy+Q1+LSr5sZdde+yUltzIFkobmRMFqkDN1JQJjjPNsK5ug
	 8JSRgdbmc4DKe2J1NPAjOb0+fdeVT+ZUY16+Frs3oKDHaghOJSQWLL5XmAviKXFktkgLc
	 197u2mCej1J0CaTPLboNKK/cEm2Xk/elw7oYO8JaQl1/XfmFxv7oYr2r86u10iIUsmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
	b=nH7KAa8kJ0mE8DBxY4cAo2hFJd3zgXxRJ0b+nB8yT1VdysErsPB0416u7BSfTYvF/J9F
	 M00cpFmn+VuHgZJHn+hiyrPiKjA8jT6oqn26uGJWgN5vvGQ+iBoGwIeULXDSC9dYpBSc0
	 jDiJfQj0IFE+IZ0dbS0IzRffy50kMm2j9bosQDrzj8ePimU7afuEVuhlNe3hNMY21H7+p
	 xEoh6ZaVPTR5HQffdklq/0u7nlO153s23LaZLE/jEV5XjMOp9tlR/5Ef8CnhvGXDjOK5r
	 CnKML3+4gJWhdJy8u5Rk7QrxXufH1NSiSjy1CSODP75dhNH+WC4PWAgACiURB2UZwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtswiIf7;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDC7606A325
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 06:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDC7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtswiIf7
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b904d10882so4694719b3a.0
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 22:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105862; x=1796710662; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
        b=BtswiIf77swyVcYbh0zPO+tJbH5CuYTH3eGXjw0hSw5/OcnndcmqaK751OiHe/oRpf
         F+U8TwXqQHSxuKIEc7nXpWtTjZh+Y3rRCTUic0hdk2oBxDcQwt1ocQMX8C+i1vRZ4Kev
         bzBIbZHx17IT9xrPc0mgMW8mfftzkZ19Zye3sCh8somAt/0/THweynZMY+TXmPiV0NnW
         NeYB2PY/qpSBc+Mi30Yr2+mDuKGmX9juievApMzUB6vWRYGVzK9NuZVi0bu90oxcgcvC
         ckrG+ubvjJV85EvjPtmNWE9PkZE1995J2smUWwYr4AN4jGYvhkhLU5ZcxEyOyjVk3NCe
         m/KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105862; x=1796710662;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xKAXHoVPm9bDMJu96XWN1M98s5q7xHzoNBKjSF0XRU=;
        b=ENokGRtzIKLyoyZxd2ocWc6LeKkk7Zku2CHmnDvDW1x4DUtv3OdB6CCThnHjntEYB+
         7RscwiqlLsHTIqQoXLn0aNmoeUcIbTCXBOJ82SGwI6N0sBgd2h6MRVL4CtxHRptnO8eQ
         OeVGK0e+MqiJ1ww0AKoX+3gAZUo32DMsqcHhIaWH0KuRdz8voV3TjkuNzS+wSTJ7r7nC
         0FWn761j03hyYqWf4PNzMWpaYo3KNi/4QvPlNA8V+wP030SfvbXJhLx5w57wCKACuqi/
         z5yBGSGXpwATSoycA6eHycPl17f7XeucP30+uAYt39QlDoBYo8qasJ2Yz9B6kC6czkwm
         cpFA==
X-Forwarded-Encrypted: i=1; AL+hErFGsQr6l10QsW5zo8gdmQTRZQvUHqi4uflmvGnaxUFv9Zbw3Qs4PCjYKvRsr/6OfnQw8n6SLK/1CUhh@vger.kernel.org
X-Gm-Message-State: APuU4Z9dQlzzqOhAMcPlNuv7LHnizFGfOlyYFIqz+8cIXz6lrV4guarb
	kpug3xYi+o7FjW1MPIfwO+xJAyveD9ocWTbbvYvupP8tQZlepafIOQPn
X-Gm-Gg: AZFdTZebvm+j9SDTiT5JQvELGdvbn95yzPz6k5y3kW28s8hpHkiIXRi486BExZlNq3u
	nFTodMP3cQe+hWutrA4atLTjsSarOzMl4rtlEVOSVYfJi6Tx/RQX9V65BxMU9yv5KOeZca42dXT
	/nesTZtl9ZfWgMfmxOcZnFzZFTI6ltzGRv1aUDuFsijOYbORavrQSm+5OMNq+TjCTxJNMrkwnOI
	C8DK1wbT5Mw+teA1BY3aH/fwPGRImiQnrgkVpcwCd2KrQdh//pdUQqyraV7JaSD0oRqw014FgAE
	KboeRpz1ao3WQNdZziZP8V+z44EC4syfUxjaffMAgTAhyA1M1A8Sy7Igz7TTDrOxxj+9FjwY6J/
	CdNlVK4YsOy4O2njWPjslQZrn2DISrE8ckRoIefcLat0yPpU2ULiMbTSxmeX970nKqN5iDgszRH
	sklszJ/ULWcMmpPUeflSmS8er9xDDFURIPtH0Yee712M6Cat4aMCxjaqpUgGu9WmdL7p61ESSiW
	LBAKgCdArzE9G1sgIT7VspNT7Wtr7UJrA6LudcmCkAgCKcxXDYLIwvfC+F7HXlQAOS653+IDIwg
	WtukfPkxcOLZy8ZTdvy4b3Zz3KgcKAUvRgTMw2rkLE3UyL7kFeeQ7CmZrytPk8K3oSot3zrjc3g
	mMgna59196WFJXg==
X-Received: by 2002:a05:6a20:c6c8:b0:3f9:9114:8030 with SMTP id adf61e73a8af0-4014ee51501mr38629130637.72.1796105862110;
        Mon, 30 Nov 2026 22:17:42 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f83dsm19214714b3a.39.2026.11.30.22.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:17:41 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: willemb@google.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net/smc: serialize clcsock release against CDC
 receive path
Date: Tue, 01 Dec 2026 14:17:30 +0800
Message-ID: <179610585056.84615.2078192857285494033@gmail.com>
In-Reply-To: <willemb.db8d33da2b70@google.com>
References: <179550535135.21127.16258389542236461283@gmail.com>
 <willemb.db8d33da2b70@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Willem,

Thanks for the careful review - you are right, the conn->freed write in
smc_conn_free() (under lock_sock) and the new read in smc_cdc_msg_recv()
(under bh_lock_sock) are not mutually excluded and would trigger a KCSAN
data race.

I have sent v3 with WRITE_ONCE(conn->freed, ...) in smc_conn_free() and
smc_conn_create() paired with READ_ONCE(smc->conn.freed) on the CDC side.

Thanks,
Qican Ma
