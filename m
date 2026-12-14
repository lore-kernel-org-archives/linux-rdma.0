Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242660;
	b=RJg2trHo++FOOWohLZSrDrUZeWeD47vOFL47gU3z+TrpWEH45X+o03Mp1ecp2dVhhFCF
	 z8QGOkRjMD4aNVfEaziNtXIDcSWKKwIpcPrfZazWsr8j6w1/yt8GRI1WC1K5CTQyAejMS
	 8jmJi05zNanIQzuDSwhGkgfj3yaG86iICLYg0FfaxeAGoUFBPgHMZ7rYuIXK+BbgcB3VS
	 KfuC/+fOgjZ0HdvJy1/7OqLdccnkkR2zOEOopRRmpgEytrXH8wtbJXZxEV5BjpB5r7at9
	 9cp34z191cJhaNQVjqg9ubKMiwJgKBaDEwoN2Lbyf43D09Ur5HWeAK/sHSELYoT7APQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BMMtYidyhRHmug7B02XefDDll8ZPy65DigpXLrGkXCs=;
	b=XS5GjQ8Xtd3sX/Id2K66HJpH95yFmsz7nR4PMWttYUN2w3RJwvadWkiutUa6Og1+MBiq
	 gReqD0RGTZu/3uAX6P2rDUXYyn1J6/EaQyNDmROGvYrlESyZhfkb+pUTQPJhCbYPpj2IB
	 cqfqdyoa5JGNveF3YbPTlNySISbL6QBMmxR4Z61S13Fess1CzgpB1IhlXkBUvDXCBY0X7
	 dSUjUOgWh/VrlYsaDmMRwOR2YpXSQzvCpK2klzLsMIvDQaHG2CXUFXoHf+R3MxQ4tbj95
	 zyQ7dGvGV1YItz6Hd4/hx1WJdHqjdOrYWa9xsPOaHqtuxUG2npPSJyNRyRVkOTH076g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+UoE9OY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFB9606A327
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 10:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+UoE9OY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD79E1F00936;
	Mon, 14 Dec 2026 10:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242660;
	bh=BMMtYidyhRHmug7B02XefDDll8ZPy65DigpXLrGkXCs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=a+UoE9OY41FYqk85TJFsWSCE55Ro+1AlaORmMRZ3iyaGeXoLsUUj2O4lDVtz+Lv50
	 sD2JSxiAjNzMoJXo/TvRATnciKrvHWt6zRIvzgAE1xh7VrXgylNvX7wzU8sEHoysIh
	 Uj4unhTfFk3N8Dp+RNxyvfBRLbl4nasNmBcRvw2yGEFoLTMjW1WPj2U6RagBeyKkva
	 bRueka/ntlr/fCwMrcP6VuhJ4N8L5WYv4Hrf59zTqmvUbg1aicIgQl28TL34HN0wgr
	 thQXEQO5v7EHKzJQUaB8HJfNJ/0Rrj1O85CjgffdrJ53KUb058vFFvlHgHOlTXzDZ/
	 yGNKuVZKl4/Jw==
Message-ID: <sashiko-outbox-268260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/5] RDMA/rtrs-srv: bound what a client can make the
 server read and send
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
References: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:04:19 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 2, 4, and 5: no issues found.
- Patch 3 ("RDMA/rtrs-srv: zero the chunks when allocating them"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/zmpgofQkCOtOIrcT7sR=
8l11xAqG8ktqrwjRI@talkjune.com
