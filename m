Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888365;
	b=vidmqKXTTpbOsL7I7llw5kSb7s611DElnTOHZ98fiVJJrE4EfMQ2Pm0BT2xpH6Sho+1o
	 N/m1qDJoBmyR2g5Koxhub0OmOOBbNLYM/cFJDS1aaGc9RlWan73wI35xMZJxAC795m5Ur
	 5Ipu5sw4TqUU0c4MaQG5aANwOio/x76te3F6Q0qU7TUbp80+NvxEGNCvvloL/wzxCl6m2
	 QDmXAp/4DqE43dUVS9wFZOF4CqwrDEjaGnGL9Qe7mxyng12wRR+DNG+ptQBCamWp+H4EK
	 x17rRBFYQLhkcwz1/i76u1W7m7cNXlnUbxnRCchml4VxcCdREVrUfRrKmn8hp0W9qlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 Message-ID:Date:Subject:From:To:Cc:Content-Type;
	bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
	b=Mwuix3LtofK617BDYJVOyqySDESRZDAyzV3k13C2/fJ7TXrTMhPMe+9oB0F075+kVt9e
	 cbtigFtD/dgzH2YlWQICYRkB0FycfFnWl1Q7LVhECsPS96SPLq8T/UO/YDFaS3J3Qf6gI
	 12mCkdMsKEWYv3y+JifMfgfPTUDKpbQl/lHQ+DoG6hrvS/aLe3uL0KPvF3UXfOJ8hpHH2
	 P2QJp9CQIUe4hoUhuGa4HpQA6Z50Ijn4EMgyLAZZW8Q0qPTLYK00nR51efaXFnY4eNPMT
	 famFMJ96nfttlofLS9VzgBPB0qXUcpopsD2HAn1FofMEbsERZjbv/USmVEzBnT0Plvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGtd9gp9;
	arc=none smtp.remote-ip=74.125.224.70
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC6B606A688
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 07:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC6B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGtd9gp9
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67dabc6d5dfso3047915d50.2
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 23:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888364; x=1797493164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
        b=CGtd9gp9ljF7ZdRz8SL/taAra4oCFApkJMsjY3WXvf0uXUuuKrpCDcVEckl5+mk7Jd
         /V6nljyGXyMawlWp41NRZrVLL8SzZdnrjbiDxmWofjfG5yYwlotsk9OHc7Pqk+Yt7Yyy
         eft0Wd+n0daol87D5X8d8rPWWOrPKMTXSFz+ZtgGbO58ogpYFob9mqZC6eS5Of1ZQm0a
         xrsBJxP0tTnxk+MDajZylBxHxUgK0turlxTrULcdLdY6SmTg0CiYorNFbUHs1jAHSUs1
         Rhr71Bo8Toy1rr3q87Gtm6y/DjMRcq3U4h/cztBocti9D8QRpM9l+QT9WpU6WLB5UsHN
         C1GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888364; x=1797493164;
        h=content-type:cc:to:from:subject:date:message-id:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
        b=yeTe+oQ6FkLGnhjvvF4MFuVPTRIppl6+btBpTafAsmma1Rd940IdfTck+qqNRDd8+L
         dcOp47towQJna/x6w06puM4GyJrLkSxfQpeovl4aCKPeuscucfDeTPKAISkBuKU/Yklf
         W+BfNTEX+lkzC7SXeeSlfYWJGuXorSgKh11ez6XLWFHZQIgxnQsE6f3of3w+naJSjea6
         e56Sk0z1GkN3o28/AkjYML8v19upc3MeLm6MxagipHtU1sv//BacvcNNJaehcO7znejr
         htfHQyli4giCOb5M3/s1YxAyRQsE0gjtO0WEtYSARmQl31ywhXhrsUQJN0gDhqp5rq97
         mvdw==
X-Forwarded-Encrypted: i=1; AL+hErGzexwOSZhp9gjD72tzVo09zuhyX+FVy+Ex+lLmkT8jJYmngVJlXvS5wkaVPjML44y46SAGjXxXrriv@vger.kernel.org
X-Gm-Message-State: APuU4Z8VMoQMZK7sJuPyYktOUmlCXGeuMr6AKMhueyikSI2SrRdzL1AM
	uVTJE7TsrlIV0vmQtoXNSKsLhnwL4dnB13GTKsXayXsXD7xpgBVoKLyubMR0UboW3R4HklWsh/B
	/Agc=
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:690e:4386:b0:67f:f79a:18ea with SMTP id
 956f58d0204a3-6802dafa1fbmr1548597d50.23.1796888363596; Wed, 09 Dec 2026
 23:39:23 -0800 (PST)
Message-ID: <autogen-java-a0178cb8-759b-430e-98bd-40ed633132a2@google.com>
Date: Thu, 10 Dec 2026 07:39:23 +0000
Subject: Re: [PATCH net v5] net/smc: serialize clcsock release against CDC
 receive path
From: Qican Ma <goonsomeway@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, 
	sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com, 
	guwen@linux.alibaba.com, willemb@google.com, linux-rdma@vger.kernel.org, 
	linux-s390@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Hi,

Both High findings are overtaken by events in v6, which is already on
the list:

1. cancel_work_sync() on a never-initialized abort_work: fixed in v6
    exactly along the lines suggested here. INIT_WORK() of abort_work
    moved from smc_conn_create() to smc_sk_init(), next to the other
    conn work items, so it is initialized for every socket regardless
    of whether a connection is ever created. This covers plain close(),
    listen sockets and the smc_close_non_accepted() path.

2. Re-queue of abort_work after the lock-dropped cancel: this is the
    same pre-existing deadlock pattern analyzed in detail in my reply
    on the v6 thread. In unpatched mainline every smc_conn_free() caller
    runs cancel_work_sync() under lock_sock() while the connection is
    still registered, so the re-queue window exists identically with or
    without this patch; the commit message explicitly scopes it out as
    deserving its own fix. The lock-dropped cancel here only restores
    the pre-v4 timing for work already queued before release.

    The disable_work_sync() idea is interesting and would indeed close
    the re-queue window for the __smc_release() path specifically, but
    it does nothing for the remaining smc_conn_free() callers, so it
    belongs with the structural follow-up (unregister ordering and
    lookup lifetime) rather than this minimal stable-targeted fix.
    That structural direction overlaps with Mahanta Jambigi's net-next
    series, and I would rather build on it once it lands.

The v6 thread has the full analysis; happy to continue there.

Thanks,
Qican Ma
