Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455242;
	b=yaMTcz5sPW8iqWZHCBAmVQHivQ8BmtuVTsiypEJYaNzQKeudDTWvIqlpRBqK4jCYbYf7
	 Gu7tuSMSxrH3zxd+fzjO8I5vmFBMPtMnJifa2n1M/rF4a/ZC0RqwjZbNSdKbKqnsZS2za
	 0fmmdMn/w5Ad0q8cgAPjpnZSP0wHZfQRzTOM/S3L5gyl8KyZ6vxFER7BcmuZsR/aMLQEF
	 1Wtn8qGPzt3LTKf99WRj9k5Rf1TZp1o+toCV24AoZbbKVByXagKP6rNKqHhuHUJj7q9Y/
	 ihZf9YsJpvoVNt3gIy9qV7vcz0xON4W3pMTHmtFSyxcwPG5Bw/jlSXhNVI9DwRSsndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZrFDcT99cAbx1MXgFt81pUp7C/3Tsz48ZpRT59/SUkM=;
	b=YfBrFFGjMAzKq1kQAUVDJzlyVsL/nTP7jyky1WqYcRZrnpCggxBYMAc3n6d9OgBY2fVN
	 3ZK7/hvipBpT/7jcYHGO5V2ho9O5J037U4xyGRyvZOXPgzCAklAKXmzGQD+Khh3yjQ/s6
	 tr4YAdDc6HY6lLWsvEuqZBG7AcNKQBnA34XOMY2ALKFVvtRuGaFPHFu8JXwoebp5zeB6o
	 RriZafsDc1p49VQH4gXj9ZfVFtyn6MhNkkab8UAr7+LHufCsSTZHcJk+M2XAL6pHi7mVL
	 dfVLvZUrbOODjdWqBdDWc/z4mjTn9QfRbMIDOkl5OZ0tdfIauAh+BYBLyzthCAA1Eaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3g+oo4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522AA606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 10:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3g+oo4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6A791F000D9;
	Mon, 28 Dec 2026 10:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455242;
	bh=ZrFDcT99cAbx1MXgFt81pUp7C/3Tsz48ZpRT59/SUkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c3g+oo4EKsDf0hA3/QzLldFT9suPAWrWoEFStIYWf4K69R6x5jPOJH4W7XfxL+Wci
	 dJQryn8eTgay0Ayz/HZjgBxFpIybattNJuEmjhGJqBHmAOhsn8CKHio/GrzMuT/koO
	 T7e/V++IFuJ81ukHdUv3PxXUydfjI5tf0IazFI5VicxI5JGINNU0rc5bsB5TYwFutr
	 ChA5g7JCVZA7WwORFxtLEUdvXNLxsx5mUzgF8W6YDkzTOXw5YvSKW1qC9ctWue9AvO
	 5mgc0Yixp66P7PWRkS4vOPDSy9bP/G8tMWzjy70aUspINX3rN4RDZeP58AK6DIhqam
	 BQFh3G3xTh94g==
Message-ID: <sashiko-outbox-290246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/ucma: Check cm_id->device under ctx->mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peiyang He" <peiyang_he@smail.nju.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <66768E0329B0F79D+20261228104323.993634-1-peiyang_he@smail.nju.edu.cn>
References: <66768E0329B0F79D+20261228104323.993634-1-peiyang_he@smail.nju.edu.cn>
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
Date: Mon, 28 Dec 2026 10:54:01 +0000

> rdma_bind_addr_dst() attaches the RDMA device via
> cma_acquire_dev_by_src_ip() before reserving the source port in
> cma_get_port(). If port reservation fails with -EADDRINUSE or -EACCES,
> the error path calls cma_release_dev() and resets id->device back to
> NULL.
>=20
> Both ucma_get_ctx_dev() and ucma_set_ib_path() check ctx->cm_id->device
> *without* holding ctx->mutex. A concurrent RDMA_USER_CM_CMD_BIND_IP or
> RDMA_USER_CM_CMD_RESOLVE_IP on the same cm_id can therefore expose a
> transient non-NULL device pointer to RDMA_USER_CM_CMD_INIT_QP_ATTR or
> RDMA_USER_CM_CMD_SET_OPTION with RDMA_OPTION_IB_PATH. Once the bind
> rolls back id->device to NULL, rdma_init_qp_attr() or ucma_set_ib_path()
> dereferences NULL->port_data and crashes (found when fuzzing siw with
> our Syzkaller-based research tool, then reproduced with a separate PoC):
>=20
> [ ... ]
> through rdma_cap_opa_ah() and rdma_set_ib_path().
>=20
> Fixes: 7c11910783a1 ("RDMA/ucma: Put a lock around every call to the rdma=
_cm layer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/66768E0329B0F79D+20=
261228104323.993634-1-peiyang_he@smail.nju.edu.cn?part=3D1
