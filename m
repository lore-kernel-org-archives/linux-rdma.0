Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464950;
	b=A8rOqmMTM4aXz5pU7ctF28I3A72Es0UWcKna+TJDI912Wok9i+iRpPyaqjWu8AUtVbPJ
	 4QBpvqrJR7sJy3i9jyA3z+O82JrNTHBd5u6V5YAnGPIuWY0yad262v+4JKFdqbllTrLXo
	 Scx+8f6J/NA0f6igC4MJANr0Z4vGvMGcBiBvodXAnTYRKSWysu7RUaf51gTI1k4p95zFG
	 HBQ7qaaGDVgB414RTgdC7iEOEiWK9Liklpemq9cWQ+M8tv27wMd3e+DCGnbKpgS/d4pPh
	 /SXwFfJMAC4f3CkUEqSqFkSaqMh7BHvYHjS/3vB31VTjRQgoD8OE77IHFZRtt2pS3Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
	b=DazNVZhjQUjr1XJufj6RuP8JunITAghvsbqg2EsdDcaSNbpLMCwxn7hibbxhGUeh5sU2
	 2LVYPGXvWjoGjqaQlkK+qfOSFociGA86d0Sayfseny2V7rlU1VYbUMrnNAOXLO10inQ4k
	 LShaeCGzIZAXNFPmlNeUJOJI7dY7QYTjIMiBYIMFLnuz9mq6tBY9HTsL72hDrbdp/38E4
	 SdxeVGlH69iolu3Obklu9CVg2Fxh/NAvl8h+Hz6T0nqRkeYcMmn2NveUiKraLS0okxG6I
	 BRhmHvQLPLwEo80fmrQytNtPQpWVuvDx+tvYqIUm2nr4saxcX9S29TBqB0v+RvlkhjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQK9fjTK;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2819606A320
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 23:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2819606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQK9fjTK
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso54022a91.0
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797464949; x=1798069749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
        b=IQK9fjTKt9HQSRbSgHdPTEWUPaTHeeDG0iBelbsRov2l/Ke1Pl80mxHshnyj0H7spl
         YkMpmIbhIqH05QCayQDN5V47xGSECuWH6gnRZiTicHUP8xsXwWzMJ5PrfUKLOCcxXXpd
         sVeHxXMbDl8641L6HrRj0CSW5r1iyVnLC1ruSZCLFXTGJtcBmk182drn6X/dyOKMpXlr
         O4SfmMF5VLetUY4QVaqxy3Dii8KrqnlwepOD6OWdm2kMT8OGaUEEqWpg+snYAJ+L4bnw
         LcJ2ONkpFsHM3AWqtlk+nTfWfjo7GB4fVbWVNpEvQ9jK4xIpSJYNfB5KG4QorEgUx3yo
         +ohQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464949; x=1798069749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
        b=B+Aa60RMXj9Fz0IFfdqAyCO1QRPvuFtVPZKU6tM0811gbmS6FgFyyGGAE4Z4KzIz2a
         m+E64qYnuSYl+Aj/ADsivft5u2zNBRWn6HIOChGh4j8sFaq7Uwz95b16eU2D3QtP4oTw
         n1kVlHiOVyw1P/qugVC+ce9MFuXH108uPf70O14a8qEjLirXD7RfgOLnNqE+8jV2Bcei
         0wZ3AzNlneOcWLmR0aazKKSK2YAskuTyNAPsqFGTEDbRumLlQRMSELdExzQ1g4zbMJfG
         iEFPQ9E7H7s275x9562YtAIMzZ0W+GHRFuhpkrMXBVbcLvGQs5o3TK6RAxM8bmw2xGMO
         mJGA==
X-Forwarded-Encrypted: i=1; AL+hErFH6ZA8QAIIX6I7fqS5evHRYN4f8jJnoLkTh/BAuHBKZU4UE5aDWfOzg4Z6sNAzU9ab28ahBXEuxYGU@vger.kernel.org
X-Gm-Message-State: AB4q+uGJc2mJ8+1UnR3380rbYvyTcdRGNfpVYjRAQ3awwBtRWAci7woX
	rZ6IjsOspA8zA45IwTrnRenuepGrFHiKeUEy89ChTuv7oSRyGqDeW4VY
X-Gm-Gg: AZFdTZf90b3i+HG06ZskljFX6zPr1m97/4o11Jcj0fitHO7n2Kv+DbSoqBARBKk3cA9
	ZM6WFPyJJH3VXXvkXVSbmUzIfOeoWYhZWrFDENlUzP0k++g4ZUcPU96J3/JJ2I8Cow7b36/0q2A
	VKJGdBLe9GzH/rZIU1bN8qLbobK4sYwa7MPpm54x5wVuNxzGGpRyjSYIFjkbrjUP9TSwl2cxxKc
	ewjG+lC6lF8WhyaEvqXCV+yPf4pmkkBRD30Y7BfPCIAJ/wFx/oncOya190axYqrLkrZSmP+AM0f
	/jszoLIjtBurxUDaTJBbZq8SpREkx+0jB2N50A0wOmKm2spIw7POr8z94Kz9GmPkBbCSrGnxO4c
	1Qy4O8pI3CnrohlK0EbQodpDjGe7VrNN3nozaZnpGxLGOIVwoouOkWY5KEWrq7bIXdPcC/nei/6
	8ShirUhIpXGDKJZ0ql8lBkB6wQF+71Dc0Wtkcpf6RgyGa1QAzHmBiQZlHncAxo7olg+D3kuaTQb
	jWBmH7AJ0hFlFbr1rJsHb5wpJhKlRg4eZywcgZRrD89RIJasrijyppDdl2qDIg8fJnAdJ5j7acO
	IVUG1cIKUFMphyCqebmkf02Jqq38ceSFUoQy8CLVOh66zaoDkLmJ7OY5BnPDRnqBPW6eVnoK1XV
	PhA2MGQXfYVDjpZok8wgMFPFUbvaRR71ROQlWBTv0s/YBFr/ByXL5c/leq6Z2UgYcK8O0bDgP73
	r98Qs1rmFtGCQlbASWt7vsAvS55YUq
X-Received: by 2002:a17:90b:55c7:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b9691fc614mr364792a91.1.1797464949153;
        Wed, 16 Dec 2026 15:49:09 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm12857219a91.2.2026.12.16.15.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:49:08 -0800 (PST)
From: Eren <manbing3@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	dledford@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	jgg@ziepe.ca,
	kuba@kernel.org,
	leon@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	manbing3@gmail.com,
	matanb@mellanox.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Subject: Re: [PATCH net] net: annotate data-races around dev->flags
Date: Thu, 17 Dec 2026 07:48:54 +0800
Message-Id: <20261216234854.1789976-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179743519427.3136.2634335705668958258@kernel.org>
References: <179743519427.3136.2634335705668958258@kernel.org>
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

Sashiko AI review wrote:
> [Severity: High]
> Should netif_is_bond_slave() get the same READ_ONCE()? It still does a
> plain load of the same word:

Yes. netif_is_bond_slave() reads the same word from the same RoCE GID
work, so v2 annotates it as well.

> There is also a plain read of IFF_UP under rcu_read_lock() in
> cma_ib_id_from_event() in drivers/infiniband/core/cma.c:
[...]
> Should this read be annotated as part of this change too?

I'd prefer to keep this net patch to net/core and the netdevice.h
helpers. cma.c is in the RDMA tree and syzbot has not reported that
pair, so I'll send the READ_ONCE() for it separately to linux-rdma.

> [Severity: Medium]
[...]
> Should the bonding writers also be converted to WRITE_ONCE()? If not,
> could the commit message say that only the net/core stores are covered?

v2 keeps the change limited to net/core and says so in the commit
message. It names bond_master_upper_dev_link(), bond_upper_dev_unlink(),
bond_setup_by_slave() and bond_ether_setup() as still using plain
read-modify-writes. I plan to convert those in a separate patch for the
bonding driver.

> Separately, this isn't something introduced by this patch, but
> bond_ether_setup() briefly clears IFF_MASTER on a live bond between
> ether_setup() and the |=.

Agreed. WRITE_ONCE() alone would not hide that intermediate state, so
I left it out of scope here. I'll keep it in mind for the bonding
follow-up.

> [Severity: Low]
> A few statements in the commit message don't match the current tree.

Thanks, all three are fixed in v2. The message now describes the
writer locking in terms of netdev_lock_ops_compat() (RTNL, or dev->lock
for ops-locked devices), refers to netif_set_allmulti(), and states
that only net/core stores are converted.

v2: https://lore.kernel.org/all/20261216232740.1787637-1-manbing3@gmail.com/

Thanks,
Eren

pw-bot: cr
