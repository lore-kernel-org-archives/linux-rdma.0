Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590881;
	b=B7O2N0GM17B3sodFHHEQqu35opoNCjsS9NEMsy2lahzZr5b37ibXSRICSMLVCFc3FMYN
	 C+0FmGF5wZS7me/4WGuW20ghGwuCdvo0mkUxbRX7iUkAJQGIWHF9PyAw79AODsfXBKsYj
	 5Q2EMWc4ENx0aoTWO8hF8qafkDipYNeBizo15ssBp77lYAgINS4oBcOyae3IVtONONfdn
	 C5i5Ui5nQAzONVWwhf5CgiPLqW/Yj+MiHHW8rJ2lbyLBs0IXGinL/9gJwipHuEZHSvEk6
	 nMk9jN/ozr8Tx9A3R5Yc0rgXkDtmVVDOF9eg5dZ873NUHmuDfPx7gX2peB3gLNLShBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
	b=nPoOlrw9eeZMXIHNwhwqRZ7ZnUXvvJCtg8dPp9aZ7qr7IIudNIjgJeK8oLDgn0x1kd0s
	 Uy5CktPRqYZLf7zXDdpk89Vv4rWx6T5CgDHuYHd6TmVi96PkVq5yBXD8qULcSODU9/dh6
	 THupTXrzeuzYB8tQidCVcyr471j+jzbBzDd0bUx0SafBAOxY6iA3/Y/RrZh98oN51fLJ7
	 /18dYLnoy6oq/qC/5rVBFI2Cgz/5QifJmojO5oLj2knNYMqTrZbNrS7laLoHPVPSKpfAJ
	 mWVJk7Y5pPP49fQ/9DTHDHYpqMCjMUfAASnTVbko2xDjsqcCthlnFmIBZTuQbM1jxvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=wzXzDwFB;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C6E606A324
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 21:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C6E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=wzXzDwFB
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8dff56e9033so459176b3a.0
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 13:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590880; x=1797195680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
        b=wzXzDwFBs2QyWfssiQrdEJHcIbJaUeHUF6UtYp9nFcHF/gz0te5pFR+GHBuR2pSgyz
         5uSr0EkV0CdRDbZRuKPwaZZjN93jKo8YOHB4qV+ydhED2MsTQnEEoJptPdPsUi7FYiQx
         RFswcXjQJ1nQKbe8GAttYozLmDie4SZVCcyOIRImj3mFr6JR5AM3Yyr9ORnX9UauJGk2
         ZcI4ezqGBoii2sy8BDEiSp5YYSUfaQc0Iizjvd3rJRiYZk6dEc/FQdQS2jZh4ornlXa0
         HGYACswEyp796YtnKUtlkdeBL5EE5CiC9gkUCh1VP9vDJBuW6NPh95ynTH3Apg2GpoPo
         ZWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590880; x=1797195680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
        b=UARxVM/S87ig0axHeIrgd6PIVTTS0BERKbqGEN5eIUcdUpDngiznCphCNQ0SHT9Pxm
         s0Lzw46BCbCFe2BaxppawDIoCRJRyN634QixWu3u64iMesbtv6s0nsP0FX4zDBOi+uzB
         m1mjP/UunrEG0zP/GxdnvzVEs6kT8XQXBbP+SINyUgzRMjEzt6QThchPx3ElcX0fz+Gy
         VpXx0YvQcdGw218jfd8KXWiZnV6hrQFFS0JheTzjgJPKYkkOWO8oMpfafQnf7lWpw4O3
         t8m+seME8l4hXQMQxODZmgJEeQCAtuiOYBC1n0ZoZ2RMTDn9GfC7HuW475ZxTiwZ/erm
         imNw==
X-Forwarded-Encrypted: i=1; AL+hErEbEm2L/bUwfJHB6Y5lrGpe5wecV2Z3GX9AhgDkIITUqAxNJaL3NbQSIRSADgmVYkVZ/gt5urfZtbEh@vger.kernel.org
X-Gm-Message-State: AB4q+uGUjzzS+1M1O3CDhsNg8TrlOx1PccHnMr9bRpn/qhIEi94t0Ih2
	Nt1anboY8LxE68z6c2+iOk8s7rNmoBEtnqnUDIU1CFtc3vFM/QnDLd/yNvPBX4J8QNUYZvr3a5H
	ZjyLVSETcdO5yQBiWO3DUnUHHAT/WuaHj0Et2
X-Gm-Gg: AZFdTZcMNmLBToi7bAekU8VyZFGkI2oiYrQY518/EHfAxwK4QMgDHvzJUxBjWDppm8I
	tfcIabFuhBLJ6yjatjNwXdoiQYaaUZ2qiQJxT2px+Cz7lnfGnRUiyqPuwymnxH+95MnuVNyEyf9
	7XcTLEyNzuabMwTjUW3Gt2urLNaTdR4m/CcCkDGpyd6Wkx2e1eOKpe1m6FLTJgEVn8OzZkv1jZO
	Iue+eK7/GIziYEiVHlhIRdpAxpf/0xq1tCWl4iT8uxNf62pcmHeTZ1F01w5HWWoUkE/hDZwegaX
	G9PzznmomWyQpDvQmPitVyXM3gJ+SDja4DMJlT8xh8xZZl/NWgK5MLpCJ4vDRIuiVx+998ealAG
	CLyJFf2QwL1F+baVgmFa9FBIC/qEa0bMVPEztWSA=
X-Received: by 2002:a17:90b:4a92:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b5e06bd158mr8339121a91.41.1796590880363;
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61664813dsm2162576a91.2.2026.12.06.13.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 907803401BB;
	Sun,  6 Dec 2026 13:00:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
Date: Sun,  6 Dec 2026 21:00:48 +0000
Message-ID: <20261206210048.1022567-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643104797.3146.10807230740872201020@kernel.org>
References: <179643104797.3146.10807230740872201020@kernel.org>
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

> Should the new branch skip routes that have RTF_LOCAL or RTF_ANYCAST in
> f6i->fib6_flags?

Yes. Will fix in a v3. Same objection raised by both bots, only responding
here.
