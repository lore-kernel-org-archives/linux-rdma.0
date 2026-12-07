Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652478;
	b=0Y6z0VhQqKR4R0gwNAwjpCfgiZZ3T6cJPHvdAKS8ZklMb5hkChgo8mehKvb21JkUvNJU
	 f0nc0QRajAt44LnCj/RiKhbq86PBBCbv9qpT8WkoQ/4AgOuPcajA4d+03nsS6socxoQQO
	 ZRIjYJIbWA36P4qpVN18hud1JpYpW1iUKoc+xe5dAJXNyhl5AFcAiEfs8wf0uZ/nNcIz1
	 OclWzWiKtUm1Dy2YzhyAJFA85WyvObkzVravA6qkzmQgDrqWvB/b9umPhyyqnWxv++2qj
	 EN6eOKyzpJx1Znn0HuFK5/RbLeZHGuMtfjuPCpPvczg5FLfjEe7rClvzE4qRvIquh5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rRxHnqBBQphp5jUldeKxlkCZ6sI+jfSjGxHJgRpK98c=;
	b=3aL/T6Q7CZRNYYOzrYMZ6+66hsZ3JH8KgyjO+TM7EpMhDu5NJziD74nmPeLH4KMfOLyJ
	 otyF9168lTnvCwZrUgWHuASI8MQ70LSLYIzzsgPCnazjIf9ZMQIs1O15SY9L+EfL/Fl94
	 k6jB51kkypT4RzuC6wyBGNvpf5csf9g0XD8MBALZEpw8KJHqmz/dX9rmi2IBczn/xHUns
	 QSBan1C0u0DeD41x0N30O/DMH5GDxFRhMrC6xbw/+c5rW/y+rafCAF2VCISdJnEhxY3x3
	 5AHZQfEqyz5oUbpQDTTbRQPQQ6VCa/gtoEvoy3k5DZCo3VdHQ//NV8lABOhTxDw1oLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2tq80Zb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60886606A330
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 14:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2tq80Zb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD681F00936;
	Mon,  7 Dec 2026 14:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652478;
	bh=rRxHnqBBQphp5jUldeKxlkCZ6sI+jfSjGxHJgRpK98c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D2tq80ZbWrUtZFxsUEAsD26+Iu55sA5N0mOQuBKV08xqC65kOF6f8x9S1PV210fEj
	 KRJZEyatqf7JosdXIQZxXb5hobjkB0pKmEdQdV20OupHHMcIjt+FT8BH8YayCYjpHJ
	 ijo02azN0wjFskqvpw+VLg+NaT5uVwEkXGPAiwVPIiamA5KS3FBjQ6q89z7E9a5o8J
	 RvaEWdSqspxy9QetTlS2GZjZlOUqP5/qIxytRLtcziumHN2gvqeHyyuu8H6KDpE3YY
	 b4dLhnMpt/cSQbgqK9r9i1YKmZgaRiBIboOMuSc+fO/JJuyft8h1YJelykHw/oAzdT
	 0rBjF6AWT8UHg==
Message-ID: <sashiko-outbox-254203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] RDMA: Fix 10 critical bugs across bnxt_re, erdma,
 qedr, and irdma
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207115153.2995616-1-lee@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:07:57 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 10-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115153.2995=
616-1-lee@kernel.org
