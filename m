Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131996;
	b=Q91aR3FIyQaONz3BkkTnjY3Jycy7+lEDLtt9S7c1ktpr1aArCbE6yoFVeYkgg1z7CBS5
	 4uV0MH1nRQCum8dU52S4boww9j7MeEXbTyY6yt9YRbV2JWSbo1NNU1lhV+gH4iMMMB3PW
	 xoY2IaxwYFwNke3sKuY7dVQwMvXIPwETYr5HLlZy0pR7BnCu8JsmRzR6RyjkWSXDA1e50
	 Y9RSguO7CkZ9NhLl1jNkl7PppkgbDTpaLHf41xd9bSA8iLl+3DSiY9+fEnYBpO73S++dP
	 VWVNbSVFB8QIkgM2PvYVHtDFM6dugEAPuiK2GdrLdVfhQ3umW2b+OYs2t6uRh9J7Adw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
	b=diD1YZI5QStUymBj1OYLi6yCJruyO2ouvl2DVEHKvj7GBMiSNOjOKVIElMUZt22bThQK
	 yc/j91fRKHm+tmGSbLqUdyA78vUavn2B0QDQ3N49lRIfNqLQvdvNyXt5iAu1T+ZkzAw7b
	 l2Dh1yVClZdM5hQyDfymD1fgFtoO6jK811bjcJUgudpXbwtDW40Q4Rl/F/DoZzVhIROvE
	 eEC2CDta5FJR8NofX80YAdLSz4wQuCe5iu4kvMy9qRlvTnFUmY/qY9WlvhVgArzAcW4+0
	 7W7bSZwEbGSuwP2XjM5Z8BoCB9VF54sUYdBaRVFTvq0fSW12Oq1nPjKCoRtfP3RZLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DSUvV7+V;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA78606A325
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 13:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA78606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DSUvV7+V
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9211bbce3abso90322276d6.3
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 05:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796131995; x=1796736795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
        b=DSUvV7+VuyuT45QOwhZPTmKN7YMqYzMsqq0aD/RID4AnYNJWgbXOxsXI2FKRP3RAnD
         wWpFtrdxZdSQmBEZIvR+wwYcYpuiezetCXikj/zcU1kCT1tqlGfIfFryVgZrEGHFDfBU
         HzstpzGcqEYNUoXr8V5HELv9C60iA2ZBkLExBOtiPmEQubQzLF9+5LXNe0GwBbjB5bJ0
         U1bIbx6zba18gLYDwSdrd6oJszObfz8LlkpbYJWZFSrMMZQppipvnxHjgYagGUhv9du9
         bwUxAXle2OphlGKlwDWRpE+99WudWyPWwHqbuXrBKmnMCr9lTofU9KcX9WrRN0ssh9zQ
         M6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131995; x=1796736795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ikN0upR5tnFQFRdpe+5QUov3FIJ73+SRb6KXQnjiMic=;
        b=j65OTZ9uP2WOEME11MzGnecfkRuCS4TSBb4cS+0L25tqqGGBZmUIJ1V6UfsicNNHAu
         uR8chFA3KZGH8B8TEf/8WMP9fMk/u8r0rjxIAUxwpbXJBm1zUeBcitOshUW1tMTcO+mJ
         +Tabxzpj927FOM1qWEwdRkEuzTEl+Z3d7bq9yDa3Dn+ZT1V7NmfJYgK0BhbB4gdXQ+im
         wMvrz9c/1Ss7y0bplNu2NyH9KLryANyHTGqd6Kki/6C/sCeircfd7QIrFcr2eUGqRjav
         +NC1yfixV0MXpRow8qUOiFp6Uit62teDjM8YGxYs1hpBBKqRETCX1MDv7tefhDdDyfXX
         yinw==
X-Forwarded-Encrypted: i=1; AL+hErGTySh8tjuNHGa6BVtSUL8bZBMMQZ56p3N322ufSSOJvSu8Yp6au2NR3WPTEt954yU9YihdVshMSyL+@vger.kernel.org
X-Gm-Message-State: APuU4Z9T7QEFPUehRELfGAIXbHELlSrV/54GPGFFJ+MyjPgKBtoOGwQ0
	SJBbepbvVCmOifrzsF3a7QlTrSpw0nPqYv/lKSSDpvvtcuTIsRgqbM+tFlYih/7+VFQ=
X-Gm-Gg: AZFdTZcVT1QYVBxYfx2wvGpbuoKz2J7Ka4jDOXU0p6ExkLZfxkcmOkj6ToYSXjkbTuq
	XVhGcF8oRu1z9CgZNWVXJezckN4l5k+Vfl3PlJdZ1RXn5+baR/Va5dVLwsvgqepMBjZ92nQjXW3
	ysndmYDQrXOkbi3gPpnzrLo/MQFokWawz5ADMDdgC+IggRhPV2rExqQyN1dV07nmtaKmJupsug8
	IxSlMwDMbL9/h0slZbNQ8QM8ZmDi6P9kzNQyBb59kJ/FRmOq+QR3IIwZz+mJZKKkNAVzko+yVCu
	wHXK5BiOrnXQDtvD/7f3rZjyz2V4JFTfGavqjQzUdMGcM4SN+C/EIUXavlH44wc+pT77IdBKIto
	lQ6/9hKBCFrhM0f0OIUJNi/SEsd9YCWejGrlLJauepormWRXRRW1Gww+ZZzjHr9uUpr7B3Z4+GM
	8ExDzP51H6TKc+xNKCV2lsMdfqi3RC1QKMTiuvkr7deW1Ztt3S/ZUbyUKb8gazMIXDxwPzIRFub
	qo3+Z63UhH9pqXUzx7g/Dgoyo0ajq4hQkTvRJJexygrT6UBYeDSSjl9eoeq4SSL7yNPrYaCsqkd
	ywwyEihRrIm/sPGwKNlYl00mS4L8/YS8DRS7OKBL4HVN/fAy+LhSk5+iMv4jshgvJFO2XEvA1Av
	IsQ==
X-Received: by 2002:a05:6214:1d06:b0:920:faca:a7f with SMTP id 6a1803df08f44-92134b393a1mr711905506d6.48.1796131995409;
        Tue, 01 Dec 2026 05:33:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:f93e:7018:6806:9e16])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a15b99sm323278196d6.38.2026.12.01.05.33.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 05:33:15 -0800 (PST)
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
Subject: Re: [PATCH net] net/smc: abort old connection when peer reuses RMB element
Date: Tue,  1 Dec 2026 08:33:14 -0500
Message-ID: <20261201133314.21489-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <de75d515-59fb-4be4-b523-3ac3d44ce62c@linux.ibm.com>
References: <20261129001734.78551-1-bugs@stellman-greene.com> <de75d515-59fb-4be4-b523-3ac3d44ce62c@linux.ibm.com>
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

On Tue, Dec 01, 2026 at 02:09:51PM +0530, Mahanta Jambigi wrote:
> Can two handshakes deadlock here?

Thanks for the careful review. I agree with all of it, and I'd like to
withdraw this version.

A follow-up test on my side also found that a connection killed this
way keeps its send buffer and RMB marked as in use on the link group,
the leak Sashiko flagged. Together with the deadlock you describe and
the stall behind smc_client_lgr_pending, I don't have a safe small fix
for this version.

I'll wait for "net/smc: fix sock reference leak on abort_work cancel"
to land and then look at the asynchronous approach. When I send that,
I'll word the changelog around the duplicated element index rather
than the shared rtoken.

Andrew
