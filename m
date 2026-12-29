Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549692;
	b=UD4I1G0iWcrsYypj58DmIJKe8UfMl6ryUNC8ZxjUZHDX+CWpJhLVQgyCIhMzFRv9oBMf
	 DFyl8ZN6zGfncYxPvairz7kD66qGwCXaGKiDUn4W+AGv5mYTr4FrJ9XLwKwaP8vLbofmo
	 iHyaVIicMYPpkOErz+/XXXPZwQvlFiuHLobo4XGkO6NCDC5aP8c6RSt5aq3Y/tdXcoMpV
	 PivamHlN5brFt+G9gcrf6vpq7Qgt70W7KjMRZex3sE35Dd87LJDysTS5Qilk774zeA44V
	 fy2wKPi8mgIbr/YTVPdLV9QmPKeN6XwDd6EepKFPikcefrLXNOGLE6p4EkBtW+L4x6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iv8kc5bz9RT9khre0A7S5hfZN7LzzEAMyetzOTSUG2k=;
	b=boNcM7Q5fLk/JmIjuV/0aZPQKMmEIYLRmC5VghuMDBy2ipSMoNiUVudZmqrTr1wB0eSO
	 rlBN3filpqf5ci4bEtC6TqmPpxWlXS4jUgl1buSmSKwggkCA/Zpki8Qrrlwxmx9Zy2m8m
	 +yCb5SjRZGmJibKiaCfsoB9a2TFWDJCdWyxv3lIUvx3pANdHTdkRm1OuH1rD9dEPNH3+7
	 foQ9xe+GNRvUzmuKnruBfJOLE7P7Fmx1eVneq1wvZDRbkkpRS/n02WJGv7itaosGbqMMM
	 7h75KVCFYboS65wNvh292TsArFIy/i0kCM+rzobCG2F820bSZFP9keip/OVQi88TFYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ispjODzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C90606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 13:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ispjODzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F22381F000D9;
	Tue, 29 Dec 2026 13:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549692;
	bh=Iv8kc5bz9RT9khre0A7S5hfZN7LzzEAMyetzOTSUG2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ispjODzPoNEgQV8v07R0Hv2XMo+3sMjcyXxWBdOzgoQxvbXEgoqtWWQvFwgnen6oL
	 TK1gvLYlJ/q/rTYLueMR5+QUgTmN08ZLen0lOqccCEYDWccS/+eJTo2gjreDY7Iq5E
	 l+rT4FA/JQLQEO/QBh/9N/gcm4SV10VT75RNZ6jVOUhJn49pRXGKvegKX2lwo24oAs
	 bORkVpU5gGBPOurkRgBLinPNhZ7H4BzjxjZzm/Up84smId/iftKKqPV4i03z6Fc83N
	 PhPjD7/Z7v5/BEkyAqKZWrSTu+JHyAwrRor5oRV3Y3vfC2byMJ90R4yy+itjTuAjcL
	 GcB6JHamXI6iw==
Message-ID: <sashiko-outbox-291571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/rxe: do not bind a type 2 MW to a QP
 that is being destroyed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahak Morag" <smorag@akamai.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229-p-03-v1-1-836f5e84cfce@akamai.com>
References: <20261229-p-03-v1-1-836f5e84cfce@akamai.com>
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
Date: Tue, 29 Dec 2026 13:08:11 +0000

> From: Shahak Morag <smorag@akamai.com>
>=20
> Commit 9e61a2ac6590 ("RDMA/rxe: refuse to destroy a QP with type 2 MWs
> still bound") made rxe_destroy_qp() fail with -EBUSY while
> qp->mw_bind_num is not zero, because each bound type 2 MW holds a
> reference on the QP and points to it.
>=20
> The bind itself runs later in the send task, which destroy does not
> stop. A type 2 bind that was posted before the destroy can therefore
> run after rxe_qp_chk_destroy() has seen a zero count. It takes a new
> QP reference, __rxe_cleanup() times out waiting for it and the QP is
> freed anyway, with mw->qp still pointing to it. Invalidating or
> deallocating the MW later uses the freed QP.
>=20
> Make the check and the bind exclusive: rxe_qp_chk_destroy() sets
> [ ... ]
>=20
> Fixes: 9e61a2ac6590 ("RDMA/rxe: refuse to destroy a QP with type 2 MWs st=
ill bound")
> Co-developed-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Shahak Morag <smorag@akamai.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-03-v1-1-=
836f5e84cfce@akamai.com?part=3D1
