Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444983;
	b=04HaDapbSSXRMzOCqSxr8yYUf7hs4gVryEAQplHS86f0/Ac3LczAf9/k1YiqpIguArLb
	 GcT0G6rPdCQ3/CDFPGfO4LFMso5K2fsbxuELtDmmXjsSkH56//YQUkVISuvgdsP7NjVhx
	 0K/ux6EDOc4HIdkdPYlPXR007wX93n3CjFPw0eSnufPXcjV9tRdPseNdtkyY+bzYIEGUW
	 ojTd8VqLic5kDvjMEKVQGY/ppTx7A7ELmLWQaWCd4/qIPPTf0dJgoUAldBv1heBPRjEOo
	 NH52U7VAPTfyKOMk1/AbjAEP3ONrxECIhv4faRCS910UUDEKI0zuWHOKIFqJQCwRLag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LRFCo+BTwvld3HN+Za+K8KbkW2ijn2Z49a0ld/4fM2g=;
	b=pc7qvioyEfgNycxhgPi4PHkT0CPH7rMGLfHMUmQqs59JzfbL+S4ctO+JlTPM3/Ng+s5U
	 vPOfGu0zhxqDV693gA3WXSNgj3MYbsQC4qYOqjBXLAOhU90Dgo+FykLMdMIFZp1KjFQTc
	 zHld1pD2gwoK9vxXuAzL/X/snVVk9b3ruKdA8AOFTuyY2Oh1dDxA1vpgg1T4qPxSud+YF
	 ShY3O5Cf0jaSvEqRztH00MwznIFCoam5ovSY4wx5T6MMgYoRFXa8depGue/I+7jPPT6bp
	 u1t19auizFIKc3ujAfBJ9tZlz6IzIM4chWYEGzEmrlF5/WCYlQV7+Zv2t39DPiCvK3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNJ0PQfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EE2606A682
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 08:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNJ0PQfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B28B1F000D9;
	Mon, 28 Dec 2026 08:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444983;
	bh=LRFCo+BTwvld3HN+Za+K8KbkW2ijn2Z49a0ld/4fM2g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VNJ0PQfAwrdiRTCPlPMAaTjJAFBH53u2LSsou4RreXdScUU/3//hxeZfItDn8rr32
	 MLj/nH+94UOmooI4c1bRszUwIVcw+Qi3lwZyhRvOVZyuqKr8TOZO6lqpqdomCvJFGA
	 8FMYWukGqicxRc8RG5E+kLNwOqrwYjMNIKwoS86pSye98vGEJ9xwJqIjZpRwgR8d8N
	 wws3GID3FgMTFAvJgcV7v1je6CogmL0TqCyJoSKVc5gmwsGEfDAubYsyf2IXlG7NHI
	 FDI46/kVFF4CrRBTNxdO/ELwbfHnPBR+Hnk2WzOruKBT8/AkIkHY9/mVEE2X7DmWm+
	 LF7BrpRjY45bg==
Message-ID: <sashiko-outbox-290144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@presceralabs.ai>, linux-rdma@vger.kernel.org
In-Reply-To: <20261228074504.3189928-1-piyus@presceralabs.ai>
References: <20261228074504.3189928-1-piyus@presceralabs.ai>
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
Date: Mon, 28 Dec 2026 08:03:02 +0000

> The FRMR code uses the connection's QP and cm_id with nothing that makes
> the connection teardown wait for it, so rds_ib_conn_path_shutdown() can
> free them while they are in use.  Mapping memory with RDS_CMSG_RDMA_MAP
> while the connection drops posts the registration to a freed QP:
>=20
>   BUG: KASAN: slab-use-after-free in rxe_post_send.cold+0x2bd/0x385
>    rds_ib_post_reg_frmr+0x401/0x600
>    rds_ib_get_mr+0x189/0x3d0
>    __rds_rdma_map+0x5a0/0xc30
>   Freed by task 13:
>    rdma_destroy_qp+0x97/0x1f0
>    rds_ib_conn_path_shutdown+0x19c/0xaa0
>=20
> and closing a socket at that time makes the MR pool flush read the freed
> cm_id in rds_ib_post_inv() (KASAN in rds_ib_unreg_frmr()).  A local user
> [ ... ]
> Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
> Suggested-by: Allison Henderson <achender@kernel.org>
> Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228074504.3189=
928-1-piyus@presceralabs.ai?part=3D1
