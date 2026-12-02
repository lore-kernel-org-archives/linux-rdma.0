Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210189;
	b=E4ad5u5ahQCFVA0GNvFVAHERxDHOvNSu2gnjQms+IZJHllIavDiVOp1GmYdOpOBcujhI
	 kiI15qmt1DA57IQHqlxBZgkTdmmsiFx1dOX+spz4yoGHEg9zjkrtXzcC679AD3d3KcU3b
	 G+nkMLbx1RwB7D23ftyxxV71FHLxHqeR7J+v0txBb4QH24zqOod7Gw6TYGdSNxClGG6Cw
	 NPSngqIhrknRfn0MD5rTKGAst7ydzJ3JX/rqknDHv0cWywtFyW03rTVOybieBOtblh5Rx
	 7Jbm+SKg0R6fENivaE3Z2DLNm0DmKUyFsVLDqgVKyab2RHuRVaDkWE9JGbIlizs7LhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/cwLCj0hQObAI04OwsDN56RubEl7WOi1jaxxlRsKymg=;
	b=TluKv7J0RI/k545HeaiKy6R9Mg9XeVnqORF5fcERj/bfhJZmEzsFKFeKlZF1zy4rcuIa
	 tbN8CCbqPYqZP3XxfoxTlnU6lCLV8n4cHff/iTRhX9x7j62THBZhzH3E/C8KkmNhNC8Mq
	 5zkIi2W4NvJVUvuPzIcRXm8wEppU6N/CKude2CP1QxMo+6Zz4+iUX4GurNrdsDF85y/Bq
	 q613Cnf1sNFFE4H2lGNi2GLdjTokHU1EqNTgPdme7dbnnj9DzVoFcjcHCxs60nlorKf42
	 RZT2WYee+aiJtLRLG2o/POxLeZzPzlOVRjilq57ECC9C6lecuLHIJgoRtHNV4sKyTkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9VlHklw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19170606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 11:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9VlHklw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A865B1F00925;
	Wed,  2 Dec 2026 11:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210188;
	bh=/cwLCj0hQObAI04OwsDN56RubEl7WOi1jaxxlRsKymg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d9VlHklwUoVXUPC2MIz/WfVkwrkyWc4jg/77BodwsZpbSNNlktxSL4A1/AD0MPh3g
	 4iKaYEL7cuFiiMjfnpSvBfFiKArjbbw1iurXTiwdkGOIfKxNf1Mgo+lIriJ7n3CS5F
	 fMq7u17nCTwkY6rA8SZp3/XkUhdb0rjynK666aHbcBCxP3OynlLykBGRDxQ91lBLrE
	 ukS8qO1faX+E7EqZDKQ+xBU3UQCR45lDn8N8cuMovdo8AtMTqag6bUjyd1iif6ipqp
	 Fqarhpm1TxzWBLtCWjv1MO4em55eo81i3qmkBfQixBwB3oArM+G4jdM0lXWV1cx3NK
	 gftgzb8FmVrlQ==
Message-ID: <sashiko-outbox-245580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/2] net/mlx5e: Fix channel stall on affinity change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261202110207.3387859-1-tariqt@nvidia.com>
References: <20261202110207.3387859-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:16:27 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202110207.3387=
859-1-tariqt@nvidia.com
