Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131846;
	b=wtcynty6ycn6ym4qjZ7/XlqhcSl0tEltB3QwqcbK6Q0hldfKrFMbIqNSGaudApLY6vgG
	 x8nxGMHjWGtbVXXvlK4gZh+kRv0VjiHf3ZNOQsxk1KNbDWuAkRYrSkwUvjjNE6tD0b9oH
	 aN39yN6SVrYy1BEZ1rA9CJ4vLZEjLvNjOgPY6T8czLJMPxydf4ehchUXQdkL7miQnsEQA
	 TfJoDcbdiyoPPt5YLvMk9SSdo5G3fG0E8Vq7iI2GWgjwDAtO7WuenzYFhbK4tqCgF8z9m
	 d62PH3AUT0+kpRXT6Rg4oTk+HO3X5LEaRTeweRIxi1x28FjEuZiy8SSTa/8J6fyAJQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UM3NmecNJuj32LiKkmjOFCimbiFP/98ATYtu3gJwiv8=;
	b=CKoAgfvsUFcVcKg0KVllqGIABwk45ht1532r9k3uYkbrFvZmejtzQfxTY7r5u8OF7qcO
	 RTN6+QRjczOJ6PEVEpit6ZjL/UWyOLrNv8TN6+Tw4QMdd0HGOz/oVKGaWIlWQqHjM3iP7
	 8a5kPip0mci3wLt4n5GJCbjeZS5jkvkpEQCAXaVbG3JNvTpgoSrdA+QppFRnuQBi4Xmvc
	 XtI68Y1JC04kOSQj53amF6tORvcE4z9ZHj4slYh39JWO5lskjamRynCSLhFwt4auMNepP
	 H3C0mJfkd0DQyLDA0i/h06KfkOUi3C7paDW5scirpb5TSa845Oc9VThS64RCtFIy/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gZxXab7V;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98655606A32E
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 13:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98655606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gZxXab7V
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5363316fa0cso123756091cf.3
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 05:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796131844; x=1796736644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UM3NmecNJuj32LiKkmjOFCimbiFP/98ATYtu3gJwiv8=;
        b=gZxXab7Vcil7LqfDAr4ewSpbCwqP9P+LEs11KWHuCbD4nJrrEFjAQNhPZALRNWRv7s
         hSHYrZKk3DaTi41MPoWg/nfShUlzCbjtBazs+It4+NplY+um7NJY1bm3FnEHxnHPZyNH
         MpKbXPYMOen5vOGlK4cEDNNzJ6trGeJ9UqjqobbATUPDp7wIcU4cutG88edFS03qm1Wy
         AYc0gVhHgR2J7fISdNdcFEOersqXlTYrxCvZt9KMpGFgceXkBxDKj3pSsdgD8e6+RTPc
         wsh1m1p11jZrvjGoQ+40GmdQ/YYRptS+/4aHBGlINy5VlTeMR08lZeMza7mhfMhvLYfN
         nA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131844; x=1796736644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UM3NmecNJuj32LiKkmjOFCimbiFP/98ATYtu3gJwiv8=;
        b=n1j/S9KYIsMnC/nrSkXqaTPjYKiR32PUD4RHy9Oh1aY3MXdF/LolIlUX3Xw75xYkqw
         ZuJEIZrhaJLb7dPH3qvY6C8J4cenRXjrgbmkFuIMlDuRvqXBGsKfC+HUUWyjckqhE70l
         X58d8FyRQB9zaVRFlgnLXxI5vHCquiP7O4tbSVyRLqvGYKDp5SEPnniTh1hlsmlWcoCh
         lLi8fry3fQGAS1CE82X4PIetFG2ChXXE/61PeF0gTpaamGnPaJz+NQL89yEWSMPbp2Wl
         WatTpcqdM0KJyRl7lLV9XWS6t64+g47FOPTXAXraDqzVLReNuZ+aSIj+Gt00hcINb7pW
         RNuQ==
X-Forwarded-Encrypted: i=1; AL+hErFMYYObKRCLIMMomeHQomryVGAh4o1WCUB7TiBQxaUAJKJva9aYwV2/KGLDrR09JTpxg8GSyt/Lo5Zq@vger.kernel.org
X-Gm-Message-State: APuU4Z/DLZMy3EQ2wG5k9EmtcBtzPQXN05uzTtAn/LlkmcBJJ3n47Zr3
	f2A7zg2IFjuCyf8Np7NxNdW+E4XcmCJHE7+3b4K8U4dy+EOVJHD9dIDP8q/ixUaWRbI=
X-Gm-Gg: AZFdTZfWxNPtaLSCoK8ksutcPmrsJVuYUQC7TQFybDZh2DM+xeY0OHMlDeXektnTTFm
	rQX/YKxp8cMuKajW4C89i2/mnU09vXx0VCAcmkZcrg6pmjy2soAnNl/N/Uot7+KtNIdKVnCXavj
	7nvAUOwD3m6MEXJPqw/LNeC+1Q5R2NjQyy4Gs3X2ismn+f3qy2vQHJl/vNwA/tY1Yj7kNIBA7Op
	DHaMXhvPnUZpBROMuJPhnVZOAaY++5gDmKHM2BCbR5gVBAC6q8D0eZfylEtCnT/Jo2FWyNHmrP5
	stPqMlcIczsCFbJbktfWuOfMEU0gwMZy42e8Ro2EN6V1e5GU4isD9Pbmlfkm/yfT7myOtVWObJz
	uEjDr/fr3xa/xsSnghntTJnBiM3XAwGftJljYz4YRysuWoUClng4W71JaKsE3IIaAbKjv9nDasg
	tcZenW+mxOIdtzNjqKTCbFZJM61d2O3GRdoIwo5r4deJuGMXMEXvQ04VATgkMgCDxOCbOHiN7f0
	CJnt33BdN35R/9giqv/Y2pni9HMGypUvBlRV+dkJlDMqbODEMxWerZS25Nb3M1RAlTj4myLgMhi
	DMCl+BnX097lkwS0qnBQRduS0ffNN3gd9KooEQXYfTHBFBOTcn2ffCZe006jrwK3u2fRZSxkmD0
	fLuEiJFBF+Fr/fhwiwivqFYQ=
X-Received: by 2002:a05:622a:48d:b0:55d:3689:913 with SMTP id d75a77b69052e-55d76aad14fmr683987411cf.77.1796131840932;
        Tue, 01 Dec 2026 05:30:40 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:f93e:7018:6806:9e16])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm314245941cf.2.2026.12.01.05.30.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 05:30:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>,
	Zhu Yanjun <zyjzyj2000@gmail.com>
Cc: Li Zhijian <lizhijian@fujitsu.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/rxe: Bound MR copy and flush chunks to MR pages
Date: Tue,  1 Dec 2026 08:30:39 -0500
Message-ID: <20261201133039.21399-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e7ef0930-f64a-448f-a8d6-ef5ef12813ad@linux.dev>
References: <20261128140840.59003-1-bugs@stellman-greene.com> <cc328545-3721-45c9-bcca-fa4d851bc6c6@linux.dev> <20261129001904.79077-1-bugs@stellman-greene.com> <77aba02e-64a7-4987-80f8-46c5301ac106@linux.dev> <20261129135306.80838-1-bugs@stellman-greene.com> <87a40abe-30e3-414c-ac13-ed166c91239d@linux.dev> <20261130041003.16909-1-bugs@stellman-greene.com> <920a6176-c633-4e10-97aa-cde8103e94b5@linux.dev> <20261130221231.76622-1-bugs@stellman-greene.com> <e7ef0930-f64a-448f-a8d6-ef5ef12813ad@linux.dev>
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

On Mon, Nov 30, 2026 at 08:53:55PM -0800, Zhu Yanjun wrote:
> Interesting. Would you like to add logs to check if the returned value
> of the function mr_page_size is changed?

I added a log inside the copy loop in rxe_mr_copy_xarray() and reran
the same NVMe/RDMA scatter test (arm64 QEMU, 64 KiB pages, KASAN). In
the copy loop, mr_page_size(mr) returned 4096 and PAGE_SIZE was 65536,
with and without the patch.

For a copy that started at offset 3584 in an MR page, the unpatched
module copied 1024 bytes in one chunk. With the patch it copied 512
bytes, then the other 512 bytes from the next MR page.

The scattered read-back failed in all three runs without the patch,
passed in all three with it, and failed again in all three after going
back to the unpatched module. Aligned 4 KiB I/O passed on both.

I can send the probe patch, test program and logs off-list if you'd
like them.

Andrew
