Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696050;
	b=VW9QaBLpuJtENbUatB0/lgR8AhU37mtM85a2OytIgKgAZNBJ9nizAFiEFOkog19woGLZ
	 795w7AMFKRynVpyoTfFbc8dprhEtcyUVAc9PYrwMlL3Z+qKOyxYjWdrbf7nQu9UJOMwnb
	 rb2ltork2o/mYO1KTMciPHriglKZMhDgKBHSi5tatJ7pQnr4oPlj9Z4/YVkReWKey0BGi
	 GE2T7Abf0eqc7ah7a/i7sKMh8I6vjioABJSJQJNj4AmrkGkW9pV+Z5di5SqpcQmpfflG4
	 0giYiJMQ2v1k1tUVvKge15gcV2WIkooNaZRJ763iW6DzOeOO86sQVPKOY97p3G9DcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Winwn7PNUuamWM16KFW888HQSyj3P17K4T0dwCiV2xQ=;
	b=LHWXctkVsgTk0e1ADA/ZzLm6m5GvGKw3+8cls8qLqBJXodVNytsjomChmj3pCJAgNZvG
	 BNkETDO4rQfcO8nQMDuS7xtSd2itD33KyYM6q7NeE2N5du2MOvkssWF7RUxEZW2x90+R6
	 4lDYbdlA4x2jw7ClWBxzWp9EzJSTedNg6ULi5TUN8dvFjhkYnne9j4GTX/nA3I0fJzlvl
	 8M7gYV5Ss5iNJz2Wll5yK3uwVT9Aa3Q07obDOuxu872PgR1GkFL/Xw6nJVU6DQCmIw33x
	 eAHu/6yNQuiGLEG5yiTfnylcCZx0I3ljFnUFxOneRMey1ofsD7bLhCOGAJml4RGiiUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7+pRxJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D6E606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 05:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7+pRxJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88541F000DB;
	Thu, 31 Dec 2026 05:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696049;
	bh=Winwn7PNUuamWM16KFW888HQSyj3P17K4T0dwCiV2xQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=T7+pRxJL/+FnJdjwmbyU6dpCP7OKa8GUiviEo78lWt6lY+hM8BOqUG4fIpS5z2ZNX
	 sBE5AVUQfx78M1u5wa/rCJMbp/m7x0mazJj7d8QiMnexqeUuetZGL5MLC36dPAqQAl
	 ki25sCm637+FCGdv17LmQbJ+9/kjfa8yZEQ6VHF3yPtAhN+y2BcmUHj4D/U7qiyMYr
	 UuyzBAtfikL393EoS7FYRGao6D8pX9e2uzLD5lSCzo3lmAEQstRVRZK+kc7AgG2bHS
	 XZWzMGt3rOdQIoFBapbLwhSs2ogWlzMOQ40xM9Uih9z2Gpg43zcEjncAE6EInDNQjB
	 T4wrRNDA3UFsQ==
Message-ID: <sashiko-outbox-293617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/mlx5: Skip released devcom components during
 lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, linux-rdma@vger.kernel.org
In-Reply-To: <20261231.mlx5-devcom-v2.01739fd7af332e7f@jaeyeong.cc>
References: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
 <26587e06-8baf-462c-bc52-a254e284b249@nvidia.com>
 <20261231.mlx5-devcom-v2.01739fd7af332e7f@jaeyeong.cc>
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
Date: Thu, 31 Dec 2026 05:47:29 +0000

> A devcom component can reach a zero reference count before its release
> callback takes comp_list_lock and removes it from the global list.
> Registration can find that component in the meantime and increment its
> zero reference count. The release callback can subsequently free an
> object that the new registration is using.
>=20
> Use kref_get_unless_zero() in devcom_component_get() and skip components
> whose reference count has already reached zero. Lookup holds
> comp_list_lock, so the release callback cannot remove or free a
> component while its reference count is being checked. Registration can
> reuse another live match or allocate a new component if none exists.
>=20
> This issue was found with static analysis.
>=20
> Compile-tested devcom.o on x86_64 with Clang 22. Not tested on real
> hardware.
>=20
> Fixes: 88d162b47981 ("net/mlx5: Devcom, Infrastructure changes")
> Suggested-by: Shay Drori <shayd@nvidia.com>
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231.mlx5-devco=
m-v2.01739fd7af332e7f@jaeyeong.cc?part=3D1
