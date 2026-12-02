Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240214;
	b=WCO4mVztCTqJtWUsSUQJ5hbZ+7T24asAzJl0hbHNtQ5P4bphR6xukvy4LgufUeaRiITl
	 mGSdzgbZIKkqat1zfWtUc2QMbdKM1L5AvhupYoTaN1LLhWAnesanDA8559imsnG4+/pXD
	 SE4Ui+XHQ8c7stcAnqUzVYz7/MthSg7POSUY3eECnPoLu3JbBp8ncuK4caxX7psSOrkRR
	 V1qayz2BsXYRWfThqmvTTqkjgcDr831l55yT2tevQCok/YpKrr3Np5j2tQV3Yp57p2RXD
	 fTII2EW3H3+908xPhPncBk9O1CJDwLO8Wet6wsdQO2RDYJpwlZrHIak2DncOzaofpOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cGVVAFJaJT0zqcPDczutY1FqV2UNkNZNB5NAc8Fsi38=;
	b=bd2QQYga9H99Jq7MohPnEELYLcd6Rj4bS7EJXjPzEZ2dT4ZAp8BzYMX27qXOZqeECrAf
	 EiD2q2JLdDtEEJj81nbz9Kxcvo+vdFC7fciyNP/jgFjYUDxKpyNms9YQ7oIRmQbhhcuDp
	 HIHZXO8u9T3Kd7kgSEytsHfZrm+fc2M5T8AVIhE+YnFPYTz+PHROCo7Hu8CpOUrWhksrG
	 nvb2sqcjejorvCPMFtlwCaX/qyqaRcZxyCSykSSHnA4s7A/HLqJSXHRTLjHqReZ2o9RzV
	 m68JXOlQB4uThxOKwagcmK4b+WWPNQX09O3figFkD9Oy2PjOG2GMIpeeD/Ja8x+eMSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmxudzmY;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B4B606A335
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 19:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B4B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmxudzmY
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so15519740b6e.1
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 11:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796240213; x=1796845013; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGVVAFJaJT0zqcPDczutY1FqV2UNkNZNB5NAc8Fsi38=;
        b=jmxudzmYwFs0U2I8UcNxzqIl43fGURjm9lt4yuFGVnc3UVG09RKAnE0piDdwJqRCUF
         yu5hKijAgDGbiSLL5KtogKgQWK2X9q7FQ5ozYG6DcwhQCJTE1uyKoHYaDgG/atGfKv+g
         +9/fy3kMmurG6+6g5yPRmhzwrTDSg25uAN10Cjc5yJDeaz/yDrA5W7jvTvCD6ZsWeTUN
         2oP6F0TIFL0T7g3D2//WSw/FPPhm5dTGRq4lWCikI+EwQoeSTKTUykx2MRcn1S3j2l3H
         eeyksTolLdCY1txz6GAcJo/5PMP0oYywhpOUNOAsVId7lRv45epg7b2D6VnHduSKUMgc
         iaRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240213; x=1796845013;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGVVAFJaJT0zqcPDczutY1FqV2UNkNZNB5NAc8Fsi38=;
        b=mKPfjNJI+3rfvQm4Kjz812id7PR0eHk0sNK0KUQSSBVJ6TDyh1/ue5LnIoIYKYuaGw
         YBef5jO44yaFL+rtZRD00BYI6qhxkyKZUle0iN+tKjjD5jh4SuatpZqQksNQfEXEXi0Z
         mG2aLK7ogMhxwl2md3Q5UnbCkWVWf0yzYyNCq/5oadg7NlyT4CnyfA29vEFBmKr2sVo/
         AB4MG221n/YvTlOco9d8keH4NnEszX/sdto1fPn7fslF/RG3JhOBruvCVYWmCHdFB6sy
         dJNPcWmXabyRPxynCRY4jnp/z+j8Z8TBjj+z5/HRg3xU3JNTXP3OvgmtijZXtBaF8JPt
         QzEQ==
X-Forwarded-Encrypted: i=1; AL+hErEPpUwN8iLaLh06S2IsdT4FGS3skQzZG5RVcwgoQwIsWYrxbaO19QlPzOBpNOAe8179sUpYrlInqwmW@vger.kernel.org
X-Gm-Message-State: APuU4Z//lqDv8xU+LeGOg02gNZX0FkKHIBYw7eQKNpnQkVSDDmqILhkb
	tsKnkaEXqJeJK5F9uH85DVfUCMR+WUuhVpR6seMQtNm7Eog0zBgDhWK24cArc2oZ7V69bTI1Y7u
	tyXbv3hX1ZDeCTDnQ/CLYqWVxWf7stw==
X-Received: from iocow25-n1.prod.google.com ([2002:a05:6602:c5d9:10b0:9e9:eb8f:d448])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:190b:b0:540:5827:6d8a with SMTP id 5614622812f47-57a0dd3f659mr40077027b6e.66.1796240212484;
 Wed, 02 Dec 2026 11:36:52 -0800 (PST)
Date: Wed,  2 Dec 2026 19:36:50 +0000
In-Reply-To: <20261130164729.981519-1-zhenwenliang@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130164729.981519-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202193650.869679-1-zhenwenliang@google.com>
Subject: Re: [PATCH net] net/rds: use wq_has_sleeper() in rds_transition_frwr_state()
From: Zhenwen Liang <zhenwenliang@google.com>
To: Allison Henderson <achender@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
Content-Type: text/plain; charset="UTF-8"

v2: https://lore.kernel.org/r/20261202172415.2785749-1-zhenwenliang@google.com/
