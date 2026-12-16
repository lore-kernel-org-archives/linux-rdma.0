Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410522;
	b=bd1c/VuM3XSuJzL8B5ZpzcYiSF5qUaVzwbeidsR8qC3SimfgxB7EfvizwQun676QJYzh
	 qrdzklmh3T9a/42cslZUMQXzgMtNeLsZUiHaAFqMuDWqFZhZiNY7f7CjcMaFPe6DXrNLU
	 S6v79rpT1xHmlv8AlyL67lStkaqO3ALz+s2k1WoFq6VMheeJeIHJVGBKDdvaY8pwaUx9v
	 02Izb5OoHFEfaPG8fxyxlQfWPTwo81OGvMR9oYwGOqXWbm3vtBpJiDvZTNQDNfC5rXaWg
	 /YC2KO36ATuxFWS9mJItHPYhWDZgCxwDIexleWuMeLTVNX2JUL674RgDRc4JICTMMYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K6sFCH7k+c/y4auVPU07b10wUst6XMnICHTulZTAfW4=;
	b=ubvZ/bApTKSzPRtgwnqvdMOaS6hLAE6a0Z7+gxPufiNgH5bi5KhtCKDQ7+E8u4gC2CBt
	 s5x6iedmGnY6VwWNtDYnxUIgFmlxqutdMghnJi5sdP/10L0s1ZRF6LJABy9bBzUGgbTgJ
	 1t5gcdB9H02U4PUAq3aFaWpOhSovTlooXWEu7RuJVvrpJDpZWs5MfCAGN1pIDKsHdQ++x
	 QkCsnN1I8s/7/f7FaYFdmr+xHb69NpBNt5M2qtZfEejZ4bFd0EqI0MY/zbzYMf2euOjzt
	 a9jYaxF6bqMNkksMaNvK30vpoUgyoa9FAe0XIpNq/m2XN/rM3mKrJScb73DWrCa2IAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EB7vFsyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347B0606A321
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EB7vFsyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD93C1F01562;
	Wed, 16 Dec 2026 08:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410521;
	bh=K6sFCH7k+c/y4auVPU07b10wUst6XMnICHTulZTAfW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EB7vFsyABZwN9AvdYPytn1ZBRal9Tg7PzlEIWFMuVg/52bewIY0UTd8PQGOHsBQjA
	 BD9fc96dwO6kOBZZl4bPXK6dMW7mdEPE7noGrTSplKDArYx9Tz8KBXhXuf9UgzQN1/
	 9YT3+uJUTXFWgvltXQgIvkHuVu10/KPw/9lE2kcAsMaRsyn76j4RVMrhmZWLoAqeb6
	 o+x3oK2f/c5KeTu5WoXLsDzDs9YDBDLQj4c7h9Z72++DiUp7driD9x3dUA//MwuCHf
	 2gwM4PJvNO1WG3GtnrpVDzS8kmtOZBvFEVnSP+D+X3ZFzeH97wCKd0r3IstcHhBrki
	 kgK+SNPwoLsDQ==
Message-ID: <sashiko-outbox-272540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v1 1/1] RDMA/umem: Fix pinned_vm accounting when the
 IOVA page offset differs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216082453.1212095-1-abhijit.gangurde@amd.com>
References: <20261216082453.1212095-1-abhijit.gangurde@amd.com>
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
Date: Wed, 16 Dec 2026 08:42:01 +0000

> __ib_umem_get_va() adds the number of pages it pins to mm->pinned_vm and
> ib_umem_release() subtracts it again. Both take the number from
> ib_umem_num_pages(), which is computed from umem->iova.
>=20
> umem->iova starts out as the user address, but ib_umem_find_best_pgsz()
> replaces it with the IOVA the driver asks for, and does so before it can
> fail. When that IOVA has a different offset into the page than the user
> address, the range spans a different number of pages, and the number
> subtracted at release is not the number that was added.
>=20
> Drivers that need a user buffer to start on a page boundary ask for an
> IOVA of 0, for example mana_ib_create_queue() and bnxt_re_setup_sginfo().
> With 4K pages, a buffer of 0x1000 bytes at an address ending in 0x800
> pins two pages. ib_umem_find_best_pgsz() sets the IOVA to 0 and returns
> 0, the driver releases the umem, and one page is subtracted. Every such
> [ ... ]
> address, for which the result does not change.
>=20
> Fixes: a665aca89a41 ("RDMA/umem: Split ib_umem_num_pages() into ib_umem_n=
um_dma_blocks()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216082453.1212=
095-1-abhijit.gangurde@amd.com?part=3D1
