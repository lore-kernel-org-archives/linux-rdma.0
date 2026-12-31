Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697930;
	b=rdsCQOd8ntOnzeKxDGMVNQuAwBDu9a0uFj1JuwCTbI1Lmkig64AulPHTQp40T/rBEQqV
	 JqAyRxjWUDteDOacZSPVqUnZaJsPxdQKbyH06ISjQ43IkbundFMwSdpY3x3tHOc8zHTX+
	 EBs++3KCQnZD3E2XZxJpzHed6D/xq2H7VMnrDc4Cqe6rkLdJNJCiccV+f2myC0cLzWvMA
	 cmc8KTeubc1swltgr5Wr222eVHAYsV1bt9Q7ou4lCfWKUdC7Yuz29xq7TieRFmndxVLsn
	 NfMYPOBXjl4urrVD/Ypr95e/ox1wJF6x7nT5lR/Bkh6HWkz3GiIPxDwdq9qLZaegTsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KLAWkeVFP8npTQjsAZebC+VC5UIEcuLQudxi0DNlx/Y=;
	b=ACqVHZ3TmxIArPyDYpLYQtuVD/qb7XD9GzC13Fuyt1Nx0Cde416qS1jPEDJHViaVljaN
	 WoKJhBwdTGyv8mxZMj6bJ+H2lmQZealXl3vM4Y9xMD1gdgWnWOH6Fkv7P564GmsoZ1WDX
	 OrtK8phYsayXj/EKPE8lJY25v5Oq12lfAXcFMZYLPOeEvTPiyC2z1t4LFQHc6m9nk25FR
	 dOZL+griJmH+boVFv2gRr2lFyzWKXR+MkqZsange6SYSJs9rFoIGovvQ3Q9bO+ddq+mNY
	 3bieEabIFz+/m4ev1ntwe9ESn4S51sXCqk1XIjoGHvclvRvhkVkt26N3vD+UJ2P3T3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLls2NpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65D6606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 06:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLls2NpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AE371F000DA;
	Thu, 31 Dec 2026 06:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798697930;
	bh=KLAWkeVFP8npTQjsAZebC+VC5UIEcuLQudxi0DNlx/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hLls2NpPGjMGDpA2Y9kC4/ypnQcqpWWdZvFDHJk8g9X6t5UuGjswE2aA8InrHvujX
	 s00MqnNiwbTltVMN13KPzY3Nl/Y9LEVnilWJ5X9w7Wn6U2XH3xYslpQSuPFKl15qm6
	 +wiRfejkuCD5diTTL/DksY/lIQVSYljntaqwNpo/iuAzzHGhnxE5gn5a5quGrlb4eH
	 FA8erEAI3G+kWAuJG9K9emCAsSzfFqkXiXZKilw4hyojOR7f4EhfS6yNOvQrqXqVWw
	 1n/x7l+bqRo5fS+bi86nXgsMJ0dljeBXN6dIAd9iZ5z5pS2ReGtg3IXnuzHHKM5GdA
	 UsHLUDOAVHizA==
Message-ID: <sashiko-outbox-293625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] RDMA/siw: Keep listener endpoint alive until
 socket release on errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261231.siw.v4.2.10f3be2b283ad83d@jaeyeong.cc>
References: <20261105022253.368316-1-lee@jaeyeong.cc>
 <850a06b0-d77b-40a2-acb9-4b3f974aa064@linux.dev>
 <20261231.siw.v4.1.d9758d483f75bb2e@jaeyeong.cc>
 <20261231.siw.v4.2.10f3be2b283ad83d@jaeyeong.cc>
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
Date: Thu, 31 Dec 2026 06:18:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/siw: double read of cep->state races with
  siw_create_listen()
--

commit 3a16d7bee823d600448b3522b59d97094a42d38f
Author: Jaeyeong Lee <lee@jaeyeong.cc>

RDMA/siw: Keep listener endpoint alive until socket release on errors

This commit reorders the error path in siw_create_listen() so that
sock_release() completes before marking the listener endpoint closed and
dropping its reference.

Link: https://lore.kernel.org/r/sashiko-outbox-198482@kernel.org

> diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/s=
iw/siw_cm.c
> index effb17bee741c..c95c6967b640b 100644
> --- a/drivers/infiniband/sw/siw/siw_cm.c
> +++ b/drivers/infiniband/sw/siw/siw_cm.c
> @@ -1976,11 +1976,13 @@ int siw_create_listen(struct iw_cm_id *id, int ba=
cklog)
>  	if (cep) {
>  		siw_free_cm_id(cep);
>  		siw_socket_disassoc(s);
> +	}
> +	sock_release(s);
> +	if (cep) {
>  		cep->state =3D SIW_EPSTATE_CLOSED;
> =20
>  		siw_cep_set_free_and_put(cep);
>  	}
> -	sock_release(s);
>  	dev_put(ndev);
> =20
>  	return rv;

[Severity: Medium]
Can the double read of cep->state in siw_cm_llp_state_change() race with the
SIW_EPSTATE_IDLE to SIW_EPSTATE_LISTENING transition in siw_create_listen()?

Commit "RDMA/siw: Fix early peer close handling on listeners" added two
separate plain reads of cep->state in siw_cm_llp_state_change() without a
lock shared with siw_create_listen():

drivers/infiniband/sw/siw/siw_cm.c:siw_cm_llp_state_change() {
    ...
	case TCP_CLOSE:
	case TCP_CLOSE_WAIT:
		if (cep->state =3D=3D SIW_EPSTATE_LISTENING ||
		    (cep->state =3D=3D SIW_EPSTATE_IDLE &&
		     !READ_ONCE(sk->sk_socket)))
			break;
		if (cep->qp)
			cep->qp->tx_ctx.tx_suspend =3D 1;
		siw_cm_queue_work(cep, SIW_CM_WORK_PEER_CLOSE);
		break;
    ...
}

Because s->ops->listen() starts accepting TCP connections while cep->state
is still SIW_EPSTATE_IDLE, an unaccepted child socket closing concurrently
in softirq can evaluate both checks against different values:

CPU0                              CPU1 (<softirq>)
siw_create_listen()
  s->ops->listen(s, backlog)
                                  siw_cm_llp_state_change()
                                    cep->state =3D=3D SIW_EPSTATE_LISTENING
                                    /* sees SIW_EPSTATE_IDLE -> false */
  cep->state =3D SIW_EPSTATE_LISTENING
                                    cep->state =3D=3D SIW_EPSTATE_IDLE
                                    /* sees SIW_EPSTATE_LISTENING */
                                    siw_cm_queue_work(cep, ...)
                                      <-- queues close on listener

Once siw_create_listen() calls siw_cep_set_free(cep), siw_cm_work_handler()
processes SIW_CM_WORK_PEER_CLOSE and frees cep without unlinking
cep->listenq from id->provider_data, causing a slab use-after-free in
siw_destroy_listen().

Loading cep->state once with READ_ONCE() into a local variable in
siw_cm_llp_state_change(), paired with WRITE_ONCE() in siw_create_listen(),
avoids both the data race and the double-read bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231.siw.v4.1.d=
9758d483f75bb2e@jaeyeong.cc?part=3D2
