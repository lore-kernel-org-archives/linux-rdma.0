Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064184;
	b=1lvDVo6ym/hZOADmFux78IrsSHxjutopRK+4LBMRGK/EeA9TSySJXF3YrxmAMl64f8/k
	 kN1LKA0skME+CDInFTC8sA9BJUlBbTWby6AFKPL3KT5OE+qxcnVTzsF3zH47/2KH8Pqbf
	 byTWEiVF8vpQ72oKmeefTG8gdaziZlPd5Yat1ceiZ0B0RusBqpW45BO6icA2PJ1EwV0tY
	 t9rkfrqjljEGI6Wcjm++HiQF5TLc07lXIkIf1NP1cOPutWGfo1x5kMe0hSIC8lq3cKthN
	 ALtMXcnXq6+QANYU1WUKRrgy6Ds0zY9V/br01J4edWdD+ZrohQH2kiYt5/YnozbvJaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
	b=pk2DPGYNUPs6f4dkXgywSnckD+TPxghx1SUznRHzRDQdSxb9mbSMg99fMVWZCtIen90S
	 UdFSDVoEEPK73yUEx6ghIfnq3AOjnA0FcToa03N/tJ/zWD/xDfR3ZlnMlUab/3TC8hcbx
	 99HpTnSqWZcbzZZk8C9BFriGKi3wDbqlU37/0Iul4StlZCaqhXTUYSwg0lOUEP0QhggtJ
	 EnJDPzcMZI/x8IgJiwSbKIYhPjvNZbmIJb9F4gUxwfRuYnMXjHuWzyhTqyeDD+nRHO++H
	 IdyMD67o7eAM4yhMXxQK8VcrY5fnoBG6bG390ub+G+2ufPDnR2Ta+ImbdlqVapMAoxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8439606A329
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8439606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso1884217d50.0
        for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064183; cv=none;
        d=google.com; s=arc-20260327;
        b=qnBgzoO68BujWc+43cin/MUNcbFt9dWxiIHIO47PPZaMg1RG9hFWmFpWCWJWZIaa17
         Zar/U8YJ2drhezQBVWefPD5/2lB9gSoyWSUjxDAm6N2YrK6hFwlATLmOkkHw/0G6JEov
         BhmLzGBxTCIa9bdKKL8oIrapi2TnUg5Z+BdSj27xzoD7rOXLeDC7tncVEg/jzKBuZy+r
         xrUjARhCMrv7OWTgYu7nhB9fE0ukafsEaNP1jRh5VXHXZYo+cE2DkaQ9xzlS2WfNvmvI
         kyC62FtVXa99IJPLwhNMuogyaGjSnrAUFNpUub9beL1zryiUcfbwpcNPhzZdI4QTMDDB
         Up8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        fh=/atWwzLfaeClRQ+r7S4K17uLmiE1Yuw73hxXtov2J3M=;
        b=adGVuipinya9cfrcNeDDjn7Ah1shF3Rj+XtDo60tF85VkwhRFne6HzRxXwne+epd4T
         sJ1yzGEC0qfwNro2Z5xPlJ3RZJoTIxWKKHfM/Vx+68KrhYBrYFrgcxMXgsa88XTJiRTK
         suAev0vbNLqIP6eWgWzQMQqRzpvxnJnOTZiJmJ3OzvkDTxdFQQn3mzvoxInC4qwaUzOX
         UJfWPPqxGuTyX9AXgsggfMkfb3AbHBiTPXiI9rDaq78izmX7KoYgm5lJTwNDXtEwT6gS
         lARZIw6L2YqauE1lj6AnDbUjn1e1pa3OJ6aHeAS2B8nbA4k2UjXqPEUjDw8GBbmU1yJb
         zggg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797064183; x=1797668983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=AIwAASbLfUYKzGdZACunTxF+t3O8jXTHp/buSdXV2B2QYNiglUC7NL1/b+ibv9v4tW
         1l687VZsP3jchzn3cGLLgXLybqTiL4AzJHOMVx107CZUWflgdH69XG+wsIaIdA3PLLsK
         aOawf99OT4mIJy2dKbhiZyfmqVRjVu4i4AiiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064183; x=1797668983;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=1Pk9JBZ8NaWemfiBN77/8vyPzGvURMBVnFZUiI4qSgrXNOmUUxLMgMJSTxMzbpC5j6
         nYFBKu9pnp7UftZMMKPxjbDryKz1qip5Nvl7b2lEC7v2HdWRFXLK6sfBBYrAJ3xNqcYk
         r+R+0Y0fUFu9cLUqtQQJHbICdQTnFW3W62/yoDGKrgRSy/nUdu0FElLuv90tSwo6XimM
         mdVmEkY7X2bNuJfrYK3k2XCILnLWvLiioku/mUodzs8JYeQU2kFDooQLJjjWALMkir29
         OgE4Up0B5cgWjvrIfEzoRQH/4lt4HM+RnsqTu/Lp7dBwUDQtzihgHPs3Rnz34A7ohMqp
         KTzQ==
X-Forwarded-Encrypted: i=1; AL+hErHvxQ8SloEBJAIHicBWeDUxgOSLgFiPlqbfHCP0YYL7VtetOdAtYA4d2m9cHnJ5eJsrMafmb/FMAQu3@vger.kernel.org
X-Gm-Message-State: AB4q+uFmWP7uv55KUWkqThN2OVFt5psjvPUB8VvKnVgC0tZXhiA5hcv2
	7HAS0OYaOKqv2HCA2rXKurf4DS1sDqtvxKFVbjeRlEb+IT6Rup7OsRJTzDEeBdw4+N9QPytyclX
	s0JTHOdO3bqFb769FLEReKqnEeEnm+XuL0iHWM/bLjw==
X-Gm-Gg: AZFdTZf9oRrOep11oIl3Wmyddt6rOqkxaVEQ2TsCnrdD4Yfwk/1cDQySD7XZ/eaFCXE
	S1t6WvfNr08KtWiFR3MEt9iiL3KkKRfmTt9hcG2EUhHUkMzfcDgIzIWS+voKtKlTcUm2zjy+eC3
	wBhbuZ0nF8bXwRSv9TXNK5Dz2DoZYJlSuPFo6B+//AVZwDV4ZW/CMSLv6X7jJ552e/Q6JcB/2bC
	tfCbEuA+rlZstTIuN2KABFMae5OTIitC+GGyeSP7eaEOhEvobkIgpJL374sGJQzeWQ9qiPUcWMZ
	GBXCay2eCng+ChTnS+o16HlUrMw9Y9DWd+PvkPLxnqB5OnaAy+DL6zgA7lZIDujH3q6Lnt0Sw39
	axbRNRlY1bhXZYtjRCJQIi19YfKoQgxVZ82hT+rl/bX5uKqNn5csrrp3u2HMhY6gq/5M+f04xe9
	oe7ZJRl2s+dLpPt1EbsR8jUZQ9O4wZ+Hj3YAPTV+kp78YbIQNqJi+YWA5l+QUfmKjFayJXJfFDl
	W8SPhQWfT/vWz1Xa+NS3oFLVXyPRM12OVud
X-Received: by 2002:a05:690e:d03:b0:679:2a90:d3ad with SMTP id
 956f58d0204a3-68067e9e612mr42279d50.102.1797064182705; Sat, 12 Dec 2026
 00:29:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:41 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:36 -0600
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 00:29:13 -0800
In-Reply-To: <2026-12-11-1-daily-reply-0021@kernel.org>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com> <2026-12-11-1-daily-reply-0021@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sat, 12 Dec 2026 02:29:41 -0600
X-Gm-Features: Aa3M54pChsYX7V4WsAh7A8B6eUAFCfX9dGHRQ0QN9i4-M5G86oGC-X-tkNcIWWM
Message-ID: <CAFaZ9eq-tVac1AxPRr22gb=xJP3NzWVUDtizgNigMKws1Hh9pw@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: sashal@kernel.org
Cc: stable@vger.kernel.org, clm@meta.com, chuck.lever@oracle.com, 
	anna.schumaker@hammerspace.com, linux-nfs@vger.kernel.org, 
	linux-rdma@vger.kernel.org, edumazet@google.com, kuba@kernel.org, 
	jv@jvosburgh.net, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
	linux-wpan@vger.kernel.org, devnull+dickson.wu.certik.com@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 06:56:35PM +0000, Sasha Levin wrote:
>> 1. xprtrdma: Fix ep kref imbalance on ADDR_CHANGE (CVE-2026-72469)
>> 2. bonding: prevent potential infinite loop in bond_header_parse()
>> (CVE-2026-23451).
>
> Queued the series for 6.1, thanks.

Could you drop patch 1 (xprtrdma) from 6.1, please? The bonding
patch is fine.

Sashiko flagged it and I've confirmed it in the 6.1.y code. 6.1.y
still handles RDMA_CM_EVENT_DEVICE_REMOVAL in
rpcrdma_cm_event_handler(); mainline moved that out with 3f4eb9ff9234
("xprtrdma: Handle device removal outside of the CM event handler").
With the backport, ADDR_CHANGE after ESTABLISHED sets
re_connect_status to -ENODEV and leaves the put to DISCONNECTED. If
DEVICE_REMOVAL comes first it skips the put, and cma_ib_handler()
drops the later DISCONNECTED once the id is in RDMA_CM_DEVICE_REMOVAL,
so the ep leaks and device removal waits forever.

6.6.y has had the same combination since 6.6.160.

Sorry for the extra work.

Thanks,
Dickson
