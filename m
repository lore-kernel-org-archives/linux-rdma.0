Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365981;
	b=gQ5YgH381Xz3zGizI/TCaTPo2qsqM/ta9o7IlHUM0uAaTS2xq1qvQ4CUsLvcLkCwt+3l
	 yTiUkhQHHpM5ld9vGuzlQtXL7iS1YeU3B12EbEal56J6zuaSrVkt9YPcl8oBJ191kwpBB
	 MAWw1baFQnlsjfjnu8Bd5FZCxu00X3LrENSxCnR9Z1PXXLkfX8n6IfywhptvbBhkwYgiK
	 a/NLHZXlZsjHMsoZLpubKjZlPYp5vZhZhEkejKMbXfK4hqMXHO3ESfhGq+qRQBIVEp8Kj
	 lwcxvTGIUpyoO4Ew1X/ftmPfs64f7HRzQbf9DtNrdEMhJC7RxR3xGHpTS0SOaNv39Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oZdVLLrRxUijeRwRloPgsiO1+699YUq2w3ek5Gzf+aU=;
	b=zNCcTEjPmsFZwI3JtAe+UipoR/r+MwzpMgmIO3jcAbJMGKhK9QKOh8LcHD04nCK+RjkS
	 Zl0WU2Ktg1TMbad//b2nxZoX1WnLlU8cZlQTKhLyqjkkodWvLTywC9hXzXZxAFLuQ5gpU
	 c1dlE5szxRq78Ph7x23Y+/L3Sfyv9xTUs7MW92R9LLSk3bVmUuV/ecIIwQWMJ0CZRJ7co
	 F7Czoj4GpQuL/T69lR4uFBi/O0lTTo5Cd9dLCRUKtwVHjfA2lzHIPvaJGvd6EGYircluI
	 4BlDOC80NoobvOmowM+nQ0TDPgD66hZtZZixpnhxtIz9dkh2+mJJq3dVkask/yP8scw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0EYt8UW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080BE606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 10:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0EYt8UW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F681F000D9;
	Sun, 27 Dec 2026 10:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365980;
	bh=oZdVLLrRxUijeRwRloPgsiO1+699YUq2w3ek5Gzf+aU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g0EYt8UWAx9MoytrYW+hQQAFpG5ln8ST/0vmCAGcBqHeEBB9ZbkK8dFkUt/ocgIea
	 4KslnUOfEFeoCtACcNCkVWHKP6Tn2fjHX5bvd0J2HPeN75qxmKkq9P99qlTuO/Swes
	 5ZdQCld3i7uDImCwogSxgMkdCmU8EYOX13pJYWZKas/WodwhvSI2kGl72tpxxtgzO8
	 OnaJX2LY7r16gm30WlgFeNUZ78BEEOPZPLtwnGH6X3Z262DlEbh2UFrTVq9zoWRoYr
	 K1OAs46mR1m0ZgVRi4Pzw25TnvSTHT2+fDpWCM7zDdiMklocqwjVfiA7TW0DLNZIJK
	 VNivbTuYxjUEQ==
Message-ID: <sashiko-outbox-289520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/erdma: Clean up CEP on QP lookup failure in
 erdma_accept()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261227095510.1926162-1-junlin_0118@163.com>
References: <20261227095510.1926162-1-junlin_0118@163.com>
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
Date: Sun, 27 Dec 2026 10:06:20 +0000

> erdma_accept() marks the CEP in use with erdma_cep_set_inuse() and
> drops the IWCM handover reference before looking up the QP via
> erdma_qp_get_by_qpn(). If a concurrent erdma_destroy_qp() erases the
> QP from dev->qp_xa in between iw_cm_accept() and erdma_accept(),
> erdma_qp_get_by_qpn() returns NULL and erdma_accept() returns -ENOENT
> directly.
>=20
> Returning early leaves cep->in_use set to 1, leaks the CEP and its
> associated TCP socket, and causes any subsequent CM worker or device
> teardown calling erdma_cep_set_inuse() on that CEP to hang
> indefinitely. In addition, the error path checks qp->cep without
> verifying qp->cep =3D=3D cep, which could drop the wrong reference if
> validation fails on a QP already bound to another CEP.
>=20
> Jump to the error path when QP lookup fails, guard QP teardown with
> if (qp), and only clear qp->cep when it points to cep.
>=20
> Found by LLM-assisted static analysis.
> Tested in QEMU with KASAN by invoking erdma_accept() directly with a
> missing QP; not tested on real hardware.
>=20
> Fixes: 920d93eac8b9 ("RDMA/erdma: Add connection management (CM) support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227095510.1926=
162-1-junlin_0118@163.com?part=3D1
