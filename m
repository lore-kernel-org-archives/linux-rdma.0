Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603678;
	b=kL/Pztt7jLhpJ8Xw0y/33r7JNhmudNFF9hU+nUOsDUAbzDQZ2S45LXik+K/M9uj7SDsl
	 ESeNs6p/j71wruJgzhQ9CtAFuqBPccsTV9G3/cUPPaUppObSNg0AGMpgARHNVcWVivzbO
	 JchvXD8qF9GVOewUAhIpJuxHZoKR+6RPOv5x+Xbreov4A3BMBonn7Hk4fNFD0jyV7XOba
	 rXCm7lUqWJRHOAPmk6DarBtuLYd3Oj8wOUh9l7t7WDB38nBtfLhFEs6uXo/FHDNjd3A3k
	 1Idm6jgKJNq2SQcFvMST3yR7ZLx2juV7pDrYniCgeMHMHNo0C9lVKMR6JEtKbo3KiZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
	b=uYB3p55V5NsVZlYUmYhnJPWOnsXP9KHePMfgna5HCcOjjuoUDG8BifExOiD78DMIYo9W
	 AhKjodQc3XTtC2TpQ0JZ8I55uovxzep0iQ7K04Uh6rdIkNzm1hKRN9i+iQHqT1q7YJIjj
	 iAq1I50332L8wSGn5+lMutVgXnUTPulkAc3aUkZZxQusHpVvNzMdEt/xgfG2XegNNPLE/
	 ImaJXaXMWndoIOd7ltXiJy7jsNfklOk+mkDo6hSkTZBmgDfTo7kAWO0jj3pdR23Vh6zJu
	 7Ba21qJwz6mytTbz4vfxbhuPCr1O/XJPTyCYLMVqRCEHy/sO514GiWcB3xFn/wqcOYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OX60ikvQ;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290A3606A322
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 00:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OX60ikvQ
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso4002769c88.0
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 16:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603677; x=1797208477; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=OX60ikvQVIKm/s3DdHNWbg6KXU8iuxh7X2goACd4n5I+AUwXxZgTSZANOsdba4Xiy+
         mIJfcj9zU1GNTOqp43PmjSXLQSxyhbxSSYPTwIyN/oDTqp/ZQ2f4mLi6dGiDX79aoFwD
         BguCc4j6suJd0ww5XOJ+jB4908gqLErFHi/uBFtppFPDgLstTDOiwRYBZnNQvt0svBa6
         EOpbQNMcGinWcULJSEOgfdo5RZxK0fEZPcynD9Zo+NllenlLRaTfzEj5TVw2wzc+nqvZ
         Ik1y2rNuJQyd1kpKqzAHqipr+VolE3z16YX5vRCOh5+gGZakCTho5AdArWpspJTVtkfW
         z6fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603677; x=1797208477;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qCmMK8/IQP+rtlEZ0pmMtreNxllvejs0VvLj12GqxU=;
        b=RS5DV2t7puq99utU7cTeKUswOhZT527tBzjukpZjscGEXXNBUmsGyNzCsrnXFIqvye
         gJyq25RHYXsTYWDarsS55JGSiNufzfeq9amwsPFvokugg7dHVbrMPoqAKSZL/yokpQdd
         uyUMPKN8ZRzS0icTdhBa1bGUEARtijBgaOOvuS9FSfs2NfWn9TEDIWq1VGpxR1/4+T/x
         Di0ZEh0UiXhAPR5DmHmCMhWAv7oytRmUq8GEyUNBEZy6gqeyDv+K2Y65WuY89I4om+wF
         twT/uNpSshg4zIAH2QPiw+0HmlsA/36CG2eKmqI4vU5C0CRsSo8LuzbsIYrcXYxb7E7P
         Db+A==
X-Forwarded-Encrypted: i=1; AL+hErGMbukHA4hAVM1qdLUlKB3lTmmo1JoX8zC66PYl8I9vyLxKUEIlYGSaueIFh15w+URLTJMJOHn3tIhI@vger.kernel.org
X-Gm-Message-State: APuU4Z/qyqcX0jV4CTIdhrcK8HQLkVqLTOAu2QW5Ef3rRYj5P4qldcRv
	2TOMPCyG+cZCfRWEMprugnHczIGWzRLJvbRjvCDja8BgFLZodIrZEfNozBzYJXTAYDfOdk9TNfh
	fWUBye9jPnw==
X-Received: from dlfz7-n2.prod.google.com ([2002:a05:701a:8447:20b0:1b5:5697:15b6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1d5:10b0:1b5:88bc:820f
 with SMTP id a92af1059eb24-1b5d70cee21mr7711012c88.9.1796603676964; Sun, 06
 Dec 2026 16:34:36 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:31 -0800
In-Reply-To: <20261206172229.3911254-1-irogers@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172229.3911254-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003431.551528-1-irogers@google.com>
Subject: Re: [PATCH] IB/hfi1: Wait for sdma_engine kobject release on unregister
From: Ian Rogers <irogers@google.com>
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this patch. As Greg pointed out on a sibling patch [1],
using a completion in a module's kobject release callback has a
module-unload race under CONFIG_DEBUG_KOBJECT_RELEASE, and these
kobj_type::release follow-ups should wait until after v7.5-rc1 anyway.

[1] https://lore.kernel.org/r/2026120729-grooving-gesture-e2b1@gregkh

Thanks,
Ian
