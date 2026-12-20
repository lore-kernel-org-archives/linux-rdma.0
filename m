Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769770;
	b=OwAIG3c2G3/G3mPjZWCBcBwhwh4oOd/Q4GJJgj3aHoBQpJI/Opl/+TDT3b0mN75EzVgc
	 LsOPix9HXgLpHjLmrvZyG5wQg/34+w+wj28J61vFjEVjCdv4lfgHRLAEsJ4mLLgCvqSOZ
	 d3BHWyfouRPsGKoJRCevRkfJV35Mnd/ZQYZMu2n872G19goWo4ezR0aAzQSyDz3v2sUMh
	 bqVyjakDN1VZYym6SQxXUWpDGeu/TBwlMvlVJwnUISac+WKwcme1PKQz4wfxyy91QaKHH
	 k4AoJE00JslOIkZxe647U2nd3rYnDVQGQDQQ+o7c/yHkfU/KIvtIqpGyCpZrDRNqkVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0jy5o8ovVqcbNVo1dTGLlal/2TWKtuy5dc+edOBTDDo=;
	b=OqLvvNCMySJNzRvJbRG8sxzTmZU8IsVnX5Q7Tx4qujd28VmSefnLbUzaj3Np5JhwqmUv
	 mvXa2iNwPIGVtn7mOSZeK0D0s57gpxxIPU0YeVbCQI1/KYg1KCa5ujBZv/tpWf/NJBNJb
	 wZcGOvpjISx7/NklhAY/18dKA0eWTSzpZnB3HnWATgX80CpXRN1RtbGoyqtLOf2HdPZa6
	 HTVfJNncXAafw9ms87NkadQj8qx4Y8xg8OFWD9aomrC8CEXTUtm/iwNpcwZuVQ2Z6wlNt
	 d56DbmMeNzy4PapeHsG5hEdNDW641jcqN/aYIuP/cydgIGYAIFSSdQaJiy5S3b12lQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JChixY9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CF6606A332
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 12:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JChixY9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2271F000DA;
	Sun, 20 Dec 2026 12:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797769770;
	bh=0jy5o8ovVqcbNVo1dTGLlal/2TWKtuy5dc+edOBTDDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JChixY9P7KQhoCoutCMwOymocGJSab4qq4baWdhn+qNOZ8j5PZ8/Tun+dT1Td2iK9
	 APcC8njOsQGv5gWXvtXILqjU+x4IISWw3GrmRDDM7mf24bbMjue9aO9tlgWOqi8L0O
	 bxopLHY0B5UnKz+ZSOjwlUba2FYdVe0eBgX4QC08eWQQtBttL+8jGlraA1+2/2244s
	 90rBb2ZfZCKdCP2PlejuDYWYiNdLj1cr6MiTOArQIN7SEDczjTARB6w1Tx2AJFnHVw
	 0o/yNlGDGPiVSoQsSbTPtsm30Pg2Fb+J4fCp3znNcVUvyEYYfl0VqyNRXR/nMq842P
	 4ruelM9JCZQkw==
Message-ID: <sashiko-outbox-280341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/iwcm: Prevent re-entry in iw_cm_accept
 and iw_cm_reject
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peiyang He" <peiyang_he@smail.nju.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <130365D408FB87E9+20261220121256.1723893-1-peiyang_he@smail.nju.edu.cn>
References: <130365D408FB87E9+20261220121256.1723893-1-peiyang_he@smail.nju.edu.cn>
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
Date: Sun, 20 Dec 2026 12:29:30 +0000

> iw_cm_accept() leaves cm_id_priv->state in IW_CM_STATE_CONN_RECV until
> cm_conn_est_handler() asynchronously processes IW_CM_EVENT_ESTABLISHED,
> and both iw_cm_accept() and iw_cm_reject() set IWCM_F_CONNECT_WAIT
> before taking cm_id_priv->lock without checking whether an accept is
> already in flight. A second iw_cm_accept() or a subsequent
> iw_cm_reject() triggered from userspace (via ucma) before ESTABLISHED is
> handled passes the state check and invokes the provider's iw_accept() or
> iw_reject() on the already accepted connection. In siw, re-entering
> siw_accept() or calling siw_reject() after the CEP has moved out of
> SIW_EPSTATE_RECVD_MPAREQ drops two extra CEP references, causing
> siw_qp_cm_drop() to free the CEP and then write cep->state, resulting in
> a slab-use-after-free
> (found by our research tool built on top of Syzkaller):
>=20
>   BUG: KASAN: slab-use-after-free in siw_qp_cm_drop+0x589/0x630
> [ ... ]
> provider's iw_reject().
>=20
> Fixes: 922a8e9fb2e0 ("RDMA: iWARP Connection Manager.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/130365D408FB87E9+20=
261220121256.1723893-1-peiyang_he@smail.nju.edu.cn?part=3D1
