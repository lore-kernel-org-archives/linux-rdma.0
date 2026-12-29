Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569705;
	b=qHoaWo+TKAk/t2XYvAXSGP8EPF0YKTA5EW7DI/tV1NeIaMdLvkoWOS2FqeFogdb0apDD
	 ktFCPDdHUyNB4vt7IdgtLusL/O6k/3z/bX3825dL/1HDwvqnykBFy6Xbagwc6Hl5Q2PQ6
	 VKMVt8zrqHM3ld3tyU9z08O0S3g6m4a80sTI5pvNQG3b03UiwtiscfDfBhQTjKD0Yu1KX
	 BUO9xU8h4MA8QbZn7bA19/g8xgGuIzjsOInnQ1Q9NSavLhpgn7/5DDhAKvTrBIkoc8WmT
	 ASamy0OWoZKUb//0KrrBZT3/M82821dRioBN8qUWZbkwRoiyaBdDL1U0qQEyVTVh4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FSp6j587cTbhfypaADZH7KxcAGbwkKYl/Jo3FpmBWQM=;
	b=h2/VivQgxdvfkx0YB8RYzpH6kLKlsa/6tfVI3N6jzUWj15RPGu41oFGq64qOmfaRGx0Q
	 MrBnYbo4Miqsh0/vjEzXPmwZ+Ssa3O1xeqy+GRz9FkvnnIynuE0IzynfG4ovWOyAav/kr
	 VF6ASfDrArkucqRpvPfgFfB/DPz5QO9E/WhW+72SlhDPbybPogpCdtoP/Yxi0ejlTYXBE
	 ymcM5KT4JlMI2QKMTawOeHgJP+bIIXvnDAKYioJ78+xnNRfqLjtZ9aTxEMcjgJYWWKPXO
	 Kgro+9gHTLBB6lCfHAIAGgEb2d9WEA0WUmTtUaPVZp8TFDg/onh30lOs8zQV0jpVczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWdFzQZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7F1606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 18:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWdFzQZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56D641F000D9;
	Tue, 29 Dec 2026 18:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798569705;
	bh=FSp6j587cTbhfypaADZH7KxcAGbwkKYl/Jo3FpmBWQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NWdFzQZCzfnXdiMwRn5UJzUu5SesMFTCxVH0xrVs/CcLkfR4O/Ldw4S1jqpWeamTK
	 05+1u034Al4yzzKXho0bWdNooNzYV1kQfAAZNsy+Hqr7SW8SSFbIu5NDsdAfd0jOqD
	 bIx8roDyspb11qZXWxNX44H6AAZgGh2ruMvaWR2jsLHhiJA7g/E1zVDHCPbGPpPuoI
	 ePiV2mudinB5T+GSIm51toGnuKAzsX4lW/jgl6TzHLPsARJRqF0r3seoIJulH+zAxH
	 tYyagRbhW2zXIStmYM6xDmjXuu0QbNHLmY23z5b+1QGGFe59OOYTFPJl2hu6WcImS7
	 Xv6EmiCh93p+Q==
Message-ID: <sashiko-outbox-291949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/irdma: Synchronize shared DPC tasklet
 with AEQ setup and teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229183032.1900725-2-rathodpriyank@google.com>
References: <20261229183032.1900725-2-rathodpriyank@google.com>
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
Date: Tue, 29 Dec 2026 18:41:44 +0000

> When AEQ and CEQ0 share MSI-X vector 0 (rf->msix_shared), irdma_dpc()
> runs while CEQ0 is active and calls irdma_process_aeq() unconditionally:
>=20
> - During teardown, irdma_ctrl_deinit_hw() destroys the AEQ before
>   irdma_del_ceq_0() frees the shared IRQ and kills rf->dpc_tasklet.
>   irdma_destroy_aeq() skips clearing aeq->sc_aeq.size when rf->reset is
>   set, and even on normal teardown does not wait for an in-flight
>   irdma_dpc() before freeing AEQ memory, causing a use-after-free in
>   irdma_sc_get_next_aeqe().
> - During probe, irdma_sc_aeq_init() sets aeq->sc_aeq.size before
>   initializing aeqe_base and the ring fields or completing
>   IRDMA_OP_AEQ_CREATE, exposing an uninitialized AEQ to a concurrent
>   irdma_dpc() and leaving size non-zero if AEQ creation fails.
>=20
> Replace the overloaded sc_aeq.size check with a dedicated aeq->enabled
> flag and remove the now-unused sc_aeq.size field:
>=20
> - Publish aeq->enabled with smp_store_release() in irdma_setup_aeq()
>   only after irdma_create_aeq() succeeds, and guard irdma_process_aeq()
>   with smp_load_acquire().
> - Clear aeq->enabled in irdma_destroy_aeq() unconditionally before
>   checking rf->reset or freeing AEQ memory. In the shared-vector path,
>   wrap the clear in tasklet_disable()/tasklet_enable() so any in-flight
>   irdma_dpc() finishes and subsequent invocations observe false while
>   CEQ0 completions continue running.
>=20
> Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definit=
ions")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229183032.1900=
725-2-rathodpriyank@google.com?part=3D1
