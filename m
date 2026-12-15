Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298254;
	b=Ok6+HOczDnPy27snY6FaOatB8CBIdNhHY3oXh/4PTDLAGnuHgztEd7clgIIcyLvDDqRk
	 pMT8MVRctwpuKqjev0QppNL80eXrULePqVVYiTQWvSkOYQ4Lby6jgdDtJHw57PHBtB43x
	 iVqKZoEn1Fcpui/hM/oLGn0g35pjLbZE1gYvm1HYQYLjHLcZRqqlF0YNac0ABsdeb0z5p
	 7Y13dXIZeETfv2WgH9abo9JQQcc8lMksmHQhaaWl+UIDHlpxvCk1eM15lStP6CcaVW/c5
	 KE62M2QuXxLEfCFMe8lfwZTTbBUlq18Tidss+czZcEAhBjHFmaxP1voBd8hzlR8+TXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lJNTm/gj7bwbpUFRdKTjtQ8M2NughcL1fwLQW4+khuU=;
	b=X61ITeTGdm9ZTWErJZb7Zk+GflB+0RTFqkrRvSxnGXVhBFQ0IL74KEDr9nfIG2qxcxp7
	 aVZAIFo2AJAgXBsQXyzFOxulx07JAMqsUW4ES09Yka4HaLkQteGvn0vXRQdBsP1l5Dah8
	 aSv5a1WeL5iAbim74Zkc675/IgtnZdSM76hKuBC+MJ6D6wZda5TzjX5U99PZgWjWqIg0l
	 zBh0eea8qXFEl+LoklXqst9xldHC5q2dpm2YoTRCIqAWsUy7fhwt0MaOI9wtA/CS04fqE
	 APL7dt5lbjjCXWzdt0RzCsx9/eURC26xB9+43QSycTpDaRfG2BWnOJm1PN5TkmCv7gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTEfqObW;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED08606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 01:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTEfqObW
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bb5afa736so26847eec.1
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 17:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298254; x=1797903054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJNTm/gj7bwbpUFRdKTjtQ8M2NughcL1fwLQW4+khuU=;
        b=GTEfqObWCScFPf3iZcbXaEtBIldylOHjfMl87Ca/JWY8zjoA/B55Mp85VVdXRp485B
         //8XyX8MxGXX0xHA7zbhZeBcwdOCUn1g+86q5kutoSh3BgUJlj9i7RvYiIo7fFp1tp1N
         QDEDAKpVjSBfJg8mZUR16yfY0jytrYFLuhzrwzMq76eoT5oKe4QLCd6JHMDc+GNZ0pOa
         iWSJ+uL+JZyV7oMxWwjW/sqBkqe/EwRkRJCxngmtEhVc+KwKUQ3h6nFirL7WIUe9ef+z
         PPIIi+M+51G0P9m/C3Qt424PWO6jFiVyqsE5ZPTDR7Szwk+zV9y7JsD30pKK7uKqWsSi
         mfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298254; x=1797903054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJNTm/gj7bwbpUFRdKTjtQ8M2NughcL1fwLQW4+khuU=;
        b=QCdeXmAlbbR8D0jjeJK1iVATWazQS5w6ekUJ+573jzYlv0EWp9GYw8GBd8/vx52Zf5
         cy7B8BSo1ZoC3KoTB8ucVc9vkiw7nH3s17Q9IphXXUS0BABJDGrow9iuQOPp0HD0YKfh
         QGspEumqC4/eAUFuTOzzgFy+jMykqjFvQnacJgDSyxnJoZWz6Tjxu+DEKr2wnV1LM2vf
         8vpCEWVtw/B/aKJ5AgVBoWWvMuj0+IoJc+yrGgMG4UK4ss3Gbv9UleeVwYdIjjImvUoj
         xYItQ3FUDgKcasAZBGTWCUqofFR67VRhy8sKMIhKJQmYGoRuxMSpyq1dEDmN3guQ/45u
         j5CA==
X-Gm-Message-State: AB4q+uFn34GjoXtI1UOrAOjRfBGJcQuALu79k8n+4jDAb1d14U17RLsc
	pcRzgoM5TFhfbgHxpZijmkvqj43wamkzropN7jjjuBop2trsEIXgGEaj
X-Gm-Gg: AZFdTZcpvoMLqRIokHcFXql+Tq+B+jDRGLi0oA9fZUi/6nVIPnJL7U/R67mP+TAdqdZ
	GNHW1BwQVwp83vCH5FrWhTdaEHVL+dBRM6JfG5W0Ldjloifb41CMhxwzRdr4pFeGq4BkfQXF8QU
	eceXUW4tKE0O8HADe1zjnEHF+75/9sJh/UKRIfVtSsLNN/ChuvhxzAQZQoI+zxv5nKccLgBMT8h
	NF35qZlHyCd5DLmGuflyw5Ar6EWFWKkQFo/b+MuF6JAvJu2G93Bv98/+tbwdVEqbtfzZ/UxsJy7
	ZyTe6nc0Iwo9k9TlLTre8m7Pv8gXiroTS9eMx5EIIprKmwX1gMQcrU9GzDgEqZXOIrxAQKFHvGT
	JmHXj7qqhFuyI8E27/+SSsGQQMhSvXh9YIvh5prUFNccD83yxeOvkgzqnkRVo0UwIMsysoeieBl
	CcwUXOScKMtB3+/C+EaAhja5mJAtvwmr+R+k3JrDtE7/UXfoLQbwp8W1qZpKPqPz24OCPHuB1Fl
	KA1wxd1urJ504ZSg2F3/CsYEuqJIfHzr+Ce9MRww8ycXOtLDvlOsSrLqOGfd1sarzCxloEivkOP
	bVmB8BO9awIqOK1u/jjOjp3YwA==
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr15719112eec.0.1797298253580;
        Mon, 14 Dec 2026 17:30:53 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3c38asm1202221eec.21.2026.12.14.17.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:30:53 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/ipoib: Check that a new child's parent is an IPoIB device
Date: Tue, 15 Dec 2026 10:30:39 +0900
Message-ID: <20261215013039.46454-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <CAJ3pJaUWWGZ2FLHNDDm2i=nbsV_XJh4LHobgUKvidnDEThkP2A@mail.gmail.com>
References: <CAJ3pJaUWWGZ2FLHNDDm2i=nbsV_XJh4LHobgUKvidnDEThkP2A@mail.gmail.com>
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

Hi Jason, Leon,

Gentle ping on this patch. Could you let me know if it looks OK to
take, or if you would like anything changed?

Thanks,
Sanghyun
