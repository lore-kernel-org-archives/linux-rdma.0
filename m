Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342071;
	b=iruOdF+4x8WAwHiGtW7dMxgUg1XbHEdfE/ejzaDQjK3Swevu0j5v6b9h1ms1gGAD1lvg
	 fCjqDHikZr+UB9ewWSNsYwAU/rqH0KJIRjgOqlBV4K3vTMUg8ZqaNu8Y0+/QV7DJwTYlh
	 W2WGfZMJ3djABovDcpVX/3ttJAslApcjNJfIMAZUEz3EuzpAhGcA8MqLEFuA3Z6nQS8Ag
	 SlQ6CQm4mcE08pM5a1PPdaoKrFVonWO/4oEEB8NLu4yuuNzRFIhzdJMl0sPCwKMsEFpjo
	 ug5LLw8/YFlxN/5WjUH0Y3NEM93vj4EVQhWil3g4KSlWBknilN1iLWijRg7KwsIcq6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dDwet09zGQWNQQE6rUWcaWGij5uVVXep6nhGjpc/78c=;
	b=SmCZo+AAJ3vfEqUwJHJokfMmAboFYOkHpFZX7cga4JAvznSQiTJmWh6Hyw1hN6FGG0uN
	 NGMTMmqedBXTRcMv7stm6ey3YJ0DuIbZuMf+e8ZbfawXzHgdiwKQ8k4VpC7vwGhzaeM6q
	 Oq2MQM91OsTPOmq5SGBiUB1xZ2aO932oPXFqO1XkRjcZkP8kKUIPBZu2wkPFZjeHEuHQh
	 YNKYAJgquUjZcDRa3kZFv2M+LMF0X3lozXEJxygy/5zTpByq/hWgBDis3rlmHI/wOpQES
	 x3jWhloy7XhFYZRqQRthIk2KclLvBbez7YkIsNTjdEtrJ4l6LAVV8smOt6kaovOMP7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OjLm0110;
	arc=none smtp.remote-ip=209.85.128.98
Received: from mail-wm1-f98.google.com (mail-wm1-f98.google.com [209.85.128.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5DC606A32C
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 23:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5DC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OjLm0110
Received: by mail-wm1-f98.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so3257145e9.2
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 15:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796342069; x=1796946869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDwet09zGQWNQQE6rUWcaWGij5uVVXep6nhGjpc/78c=;
        b=OjLm0110D1JSPoKb0oLbHrUhSsMpPnOX+vJkIUrrHHJYELKk7eGgILaNqNM+bbomo6
         sUHs3SEIyngdLKhOHUf/jkMOSk+gS3fBRA7aT8OMCGuMsVw5K3WYXt/vGRfs4y0nj9Yy
         8bZxAkowns1ret54gXUaGuLipvpt7U9bAQ4PK6/Y7X2kgGEXJLbDIid6CrVXUwRS+4Ix
         QGjg5GXlQSJyZF9/qNbvTjsUiIVA+ueiKPiI23W+r7m0DH0dpdLxFaDusRkxl6ebSAmO
         4FzvMriJ5xhjmmy/w8rcVCOFtwj0nfmVGOho//O3DDNMsY6s8kk1PX10zdxvS/kcX5Kl
         DRpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342069; x=1796946869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dDwet09zGQWNQQE6rUWcaWGij5uVVXep6nhGjpc/78c=;
        b=DXOIuepAVU7roitgCK3l1+qm/vmchXYKMy7B5KYRFk2+s/eJaHAgzTalIvhuZA+JYF
         zB+tk5HApcDV2t53JO06GIC30hkFgdi12r8+Tr+k+VWIJjzh3En2lobQJZut0EULG/Ow
         s8eo/UapuLG66dXNhhNk0dKrlth5WWvAIeFTsDMo+V9lF8CXnzEK+V2lakRIMQfKfahY
         qmhrR1I2eg1Wr7QUdSQCla8olne2sZ1Inh7oQLWP4+RhvZ0dC+QRWaJrIDGrXNwV7Grg
         Nsv3ZWqSrIyxQ3qorw2cPa4xjswscMIfOvl0GLQyqN0DNjVozB/yqyClWi36J7IXSoB7
         FvlQ==
X-Forwarded-Encrypted: i=1; AL+hErE7xhk+n41D00BD+0iKqn10eaXc6+WF/HaU6yV4sbcfoavlL3Y2s+RgD3EJzvoun3hg6Jy3Ys6CzRk+@vger.kernel.org
X-Gm-Message-State: APuU4Z8SfOJvMLOoikvESpVJHOSDGkw39kezCZif/dXcUlsgIW6Dv477
	arFdv6x2idpJKPxwMYTp7DoNvDetB/vDWEa/WpI7ZVNna6GsEHG9k23SqPZZdpwG6YE+2Ai78zS
	8IV+I6q8WwREFaOBu1MIOgmmONnAWsRoVIgHD
X-Gm-Gg: AZFdTZdzhsbf2hgLkTNFBaaqb7UDUQaftcj7+uLaYE9uJNytKjP+HInSpPuvv1HwSgE
	fCoFO8uBwhZ4502fOljOIAKElqXJNcmx/dP2t83HoXSC9L8XGVSx50JIE90khKI40rigHVAn4hQ
	gM1+Jx79aNUP/oYU/ToULC1/OB/f2CdNGyrYBeue8r8uOWLh815gAZpRN4NBeqaqg5VHR0fiGs2
	1mjlNaKej6/YfTqnci0Hzw6+NMrA7tsmPilLcyJArAKFftb5Uw42wl2YITs+IU90wktLLsyod9k
	evzvyMupRV0MeVI9D7SW40N0qjFmlb4tBXsLmdQjOIdBxremnF6+vQ/yDIbzTkiM3WsNP9pek4o
	WhxJ1FtBBLnYPunkXlqmCKgV8jptNAxP5+olz0rE=
X-Received: by 2002:a05:600c:1da5:b0:4a6:4d6b:a840 with SMTP id 5b1f17b1804b1-4bbeb8c8ccdmr4753685e9.31.1796342069239;
        Thu, 03 Dec 2026 15:54:29 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbe01ac6fesm13951465e9.13.2026.12.03.15.54.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:54:29 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id B4C843416C8;
	Thu,  3 Dec 2026 15:53:57 -0800 (PST)
From: tmenninger@everpuredata.com
To: leon@kernel.org
Cc: bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	jgg@ziepe.ca,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	rpatil@everpuredata.com,
	slingappa@everpuredata.com
Subject: Re: [PATCH] RDMA/core: Use the CM source port in IP route lookups
Date: Thu,  3 Dec 2026 23:53:57 +0000
Message-ID: <20261203235357.2432465-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203201026.GB31440@unreal>
References: <20261203201026.GB31440@unreal>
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

v2 is posted with the IPv6 source address fix and leaving Chelsio for a
separate effort.

https://lore.kernel.org/all/20261203234720.2428689-1-tmenninger@everpuredata.com/
