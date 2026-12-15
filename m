Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374754;
	b=t58x/bur+PDLManocPxhT/k/EOCC6THD7HLOLKs2iTvNUHfYn237u083c4K9fj8yOvq1
	 sSYwmQLwdhTQbcukleuU7/XjYoB5BMJ8IrEPQbGbEygYxycfZ9TJAxjyMEtJLO0pngXgV
	 I5scATDHTU9FCx/JCXMZVnk37M6KEIXlZVrDh5XlSZct6ZZyRKS/UdGGu6dvyhXZ9l0ve
	 FyHaK31szVtQLMoqrUvJmYlENksQaA9VWgwFZ8lO1Y+9H/yhi6xyMNyvpahpfAdFG0A52
	 BMKMJvHNXRPW/9uUIPdJksCWbBYaiipdkZ/r6EWGWmuzMBWBupNSBrbRqLCbCsQK37w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=GnF+vZszxm1IBx0v1vohXVVDs+/T1Dk/PekSgkHTqN0=;
	b=c7jnZe37XHsAJyOmwzdguYLwIpgUbaezqc+pm9CVdNjbSjWXG/PfoqStes4XqEART2PM
	 j7EtPmye6rx/t7G4y8Azo1Fjde8OYugSN7/ZqeHB7GNSSpkuCG7F4Qvksg+278iWpFpGU
	 jXnoIiEteK91Z3A09QHiKMVjnGoym1BFB5mioa9nfy6xuRrxC/HKY/eqm7zR1zO+R3So1
	 Kyi7gIvorkRMe6qMWMOCFKZBOufttw2uzVfiUzliKGzor3pjDix7ySAEJelkJpkLBTCvB
	 Mb0xAg206WgMqs2PqXCWtKWQd5W5+gRsLBQaYHx6LI7ZcOQtfz/1KA7O+5J8lbu7l0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=gKsLsgdO;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E4D606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 22:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=gKsLsgdO
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso606445a12.2
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 14:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797374753; x=1797979553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnF+vZszxm1IBx0v1vohXVVDs+/T1Dk/PekSgkHTqN0=;
        b=gKsLsgdOsZGNaau6KsjfHCXDY58CLd1Bq2vw58UmNPmaM8T0gTUOzaVpjv8GwTQelF
         sgoNfayXsM9/bKNFMlRimRuUbwCLm6T/z3jPfam43jIahB8s9KZ2vvVaBqucfMFc1tcu
         KjWmIE3uygVmy1UpsN9tU1EDnacvS4q2RlqP/YNnNKV6lS8M78mcqlBTJfxQb4QeZ69e
         KeYYwkxBwj2Rwge8imEM//K+7n7kij/HAyHsHIfvl3wDizvTjElHdlhlL4jB3JnA0ONd
         luLIFNBzIFT7fXLfZBv8FDjNokPHCcO6MuaDlciUWyUp1hyAklRzVhOMRVxwGcL5WsjO
         SYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374753; x=1797979553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnF+vZszxm1IBx0v1vohXVVDs+/T1Dk/PekSgkHTqN0=;
        b=yaAApBaDCe6RBKubf3LoiNNic91g1lXJm4tJOqJeqSkn61dcNBuVzFv2aHe0+e2yUK
         Bwhhi1NH8TYp+9Br4sPFyd9DTYvUtnTF5QxoGwkRJYPTv+IzFpN10g7fJKnAO+7cedoZ
         Xnr0Z6N1mED6tsslTzefDzwrd9tbr2S2iZNZthMkSLUR1wbunrH5HtCPN0oAoth8mblm
         DLZmml5/pwhgTzPflaa9J7IA6LdHmhJAyjpW3BUkjiQRYa/UwlptKfrpD1OcbphTjiMp
         O9Jjg3z/3vi4jwHgTr5+AKKHwjOPVv2aTZtIeXJvV4Eo4O6ZHtVPSmy2hfpCsWCmRX7/
         1J9Q==
X-Gm-Message-State: AB4q+uG6v2BZF2+T/L+mhbE7l9s0iGLcYqsf4ag6YSjulojwKz/dpWSi
	thJWpDLTkkF1iys6OwTiYCKtcc0mwBwX7pCwEp9hwGdr8OdlTzkqSUoBFz14c4efqQFxAKBMaSL
	VmJSS9QE0a7fCEgyV4nFqZJa5ODhk7Qy70ejo
X-Gm-Gg: AZFdTZfG5Qhncu+tyjmDKS6StRl7jNr4vSw3qQUnBXdBw/xuwLdGCm/3IGG9nce0QtB
	kpYhu5C2mn+qW+vZs53UYNoW8KxytFAPuGJyqMpLS/bhTZmdv3ttEw2yQWczcuGdjvkLMnup3eu
	GcX0XqJl4bUdyZZWPnDyU7ETB+cAD5wJ5gVcJn72KZCojzsf6foEN8gEuKSxAnI/Jr5xFzB1ETH
	eAo3t+UvBGPgv2jBwuu89x9vgCTLU/DqGCB+iBotGMxYESSOLQYvMG5FNZCpz9IukV2gHk5bobw
	IQqFuiD7UXIEVcdL1AbgjzCnvkbydGlRtZkypz1U1U3KdcYb0DUvXQeZ90TbgSG/x7GeXAPcO95
	8HHvFWpFEGTgY8r5o7CYGlfnu2Bk/e2ZQ0mMA7MBy+lNMf8Ny6g==
X-Received: by 2002:a17:90b:164f:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b94ca6979emr60243a91.63.1797374752828;
        Tue, 15 Dec 2026 14:45:52 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b943a3bce4sm504483a91.6.2026.12.15.14.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:45:52 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 20357341666;
	Tue, 15 Dec 2026 14:45:22 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: sashiko-bot@kernel.org
Cc: linux-rdma@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	tmenninger@everpuredata.com
Subject: Re: [PATCH rdma-next v3] RDMA/core: Use the CM source port in IP route lookups
Date: Tue, 15 Dec 2026 22:45:21 +0000
Message-ID: <20261215224521.3840657-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-263554@kernel.org>
References: <sashiko-outbox-263554@kernel.org>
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

> - [High] RDMA/core: addr6_resolve() breaks IPv6 nexthop-group RoCE
>   resolution

This is the IPv6 source address selection problem raised on v2. Ido
confirmed it has always been broken and will fix it in net-next as a
follow-up to his nexthop series.

    https://lore.kernel.org/all/20261208144734.GA1087364@shredder/

> - [Medium] RDMA/core: sport in addr4/6_resolve() diverges from iWARP
>   ECMP lookups

This is the iWARP route lookup mismatch raised on v1. The drivers'
lookups already disagreed with rdma_cm per destination before this
patch. Leon agreed to handle it separately, and I've reported it.

    https://lore.kernel.org/all/20261203201026.GB31440@unreal/
    https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/

Both are described in the commit message and the v3 notes.

Leon, Jason, I'd ask that you consider this patch despite both
findings. They are existing bugs that are known and tracked, and this
patch doubled RDMA read throughput in our testing with ECMP across two
ports. If you'd prefer IPv4 only until Ido's fix lands, I can resend.

Thanks,
Tim
