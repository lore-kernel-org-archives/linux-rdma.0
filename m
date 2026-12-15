Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353663;
	b=X3xSQqwHZsh+H8eIAul2v+XEwUfCyVeiGVJY3xgA93Db14jUS4K6xbM2OBIUvkIPR8x/
	 UZm724Ccg9vTarcZA9avFeljKItLGRghcqAku3KjlX0Fsmal0DetGmC36A5j303K/8saA
	 KRwthz/qlK6L8GZEG0d9ktW9JMh2eXmGm5SPqOdlbFKvCQk4G2djFfPv6CQPXCm/3GHR6
	 JS+asykFarPqib8qqdGvPMO4IloAEw/nBlP+KosV0wKM1TG+3aCv7SN4ZQ3AB0fEQqWYK
	 P4zYLWUEauJqVEpl6f9eEWpcF3tOw8IrKUnA0FZQMr/ZH5qOsq1vlhNIlkvUT2kVpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9I9CRNUhHRtnSKlBhKewqQv/BUMPQGmiYSVkGIAtWHg=;
	b=dMe5C8TKb7MmFb74bBluvhtaGYuLZBolPygpoCF8nXDE65QOPtGSzp/L3ZMu2Umuq5wM
	 iOeG/e/zy3Q5ScAAr2YX+Jj2ROblzwRzVbA8B/8fVKmZqm+qnQE/fspnb2KiknVgdac1q
	 q6XXQWlEBmwRii6iSfc7qr5Y/K0N5N0yBnif/f/UWaRfNikz/5fN3vSgEgeC/HNq4yLd8
	 6uQ90Jd1eQzECRvMxag3NYap3F2T1LnNridrCC15k7M3g3yjzmxSyOfuL80OurKV5V5jC
	 cnZA746jHPEeIEDpqxPCLFmhMGpmf9XmVSsqj6Icg1JFuC6ndBryPPKyDhDOei/7WAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILMdyaBa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E2A606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 16:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILMdyaBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFA031F01564;
	Tue, 15 Dec 2026 16:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353662;
	bh=9I9CRNUhHRtnSKlBhKewqQv/BUMPQGmiYSVkGIAtWHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ILMdyaBaETUrY0RXpjhN1GaCJMQ2/Eua9fwHATtdvuqhIDdoRgGmHauy3vtnvtljz
	 doVSiBETIb/wuorI20W50ycLa9dEoMLEXVZoT7R44677oSozlTma6WFiQCM6mBqPur
	 MdJifNiBch/P36n1xEr1weK6PvFoXE51VPxcfniymmk+RkIfZIlnfDNQH8vsqxBs51
	 Ii/oZiFvGc4JlTvTVEFUib40fVOPuHaKj7KlJlMh1XPul7zIVTRc0mJRow3C/paCcQ
	 9V0yZRdpqkcFaqI3/z2s0bvMjIQdlrMJ78ZoAiGogWHB2UEI1bdN3vyuI6i2Vl8dic
	 fj9gDB0Xb+kGQ==
Message-ID: <sashiko-outbox-271123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/bnxt_re: clear sq->swq pointer on error in
 bnxt_re_setup_qp_swqs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261215164609.262618-1-0xbeac@gmail.com>
References: <20261215164609.262618-1-0xbeac@gmail.com>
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
Date: Tue, 15 Dec 2026 16:54:22 +0000

> In bnxt_re_setup_qp_swqs(), which only runs for kernel QPs
> (!qplqp->is_user; user QPs return early at the top of the function), if
> rq->swq allocation fails when !qplqp->srq after sq->swq has already been
> allocated, the error path frees sq->swq via kfree(sq->swq) without
> resetting sq->swq to NULL.
>=20
> Both callers, bnxt_qplib_create_qp1() and bnxt_qplib_create_qp(), destroy
> the firmware QP and propagate the error back to bnxt_re_create_qp(),
> whose free_hwq unwind label calls bnxt_qplib_free_qp_res(). Because
> qp->sq.swq is still non-NULL, bnxt_qplib_free_qp_res() calls
> kfree(qp->sq.swq) a second time on the already-freed buffer.
>=20
> Clear sq->swq to NULL after freeing it in bnxt_re_setup_qp_swqs() so
> subsequent cleanup via bnxt_qplib_free_qp_res() is safe.
>=20
> Fixes: 13f9a813eee5 ("RDMA/bnxt_re: Refactor bnxt_qplib_create_qp() funct=
ion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215164609.2626=
18-1-0xbeac@gmail.com?part=3D1
