Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747705;
	b=3eLYuou8AxbssZAK4nLmAm6yoiCSK4mZuNwTeV47DEPZNNHEJhFk3Q2PsdsUlYYU8Ntw
	 IgLrUSS6NLTNgGwD2qvOxwRMjIzqF4ojTUVF2edxR35uCi5sPhUc7tGXo/Yb3nOZw2AYj
	 Xr0Z37w4/fBTMzTJIHLdWViYSBB90TVbDbVJTfAeAB6yDOxMQEaKG2zqbNxrshbogld9e
	 e18lFo+rTdIL+KS04/vK9+aDB/guJb6bZirH5DyPibod2NK4YdvjlmFmegBYELf/Emp5C
	 UDT5yACSoXB7sfK6zqnrKz/9OMvx4vZE0s4lEnFRPNClCafs+5K+yOTnpAVrT8n+ZBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BAr9Q535h0N1sZTlYowJgIBVwIzS+KLBRxIdyoLAKoQ=;
	b=CJDuZlveBsPpZ3uUuSIlD3l7Eh+PBfmIyKEgyCkRMIIAdWtt8TG6WGJcdNbScmpvMfiM
	 3UwJkpgXZcjGeLTs8PvSEJ2T95VZNYv2No+2UYgd+SaXswNMa/C8u+jrkGs3AtEFXkoBX
	 675xY/zGES9092KQU6VhK6ENB5QuUeWCHZXnMJFxGCiW3K1VUyc1+SmSl5D47RKSPOpXf
	 41C9ZYwiCREopAKRjqJQ26QTQ+vzA90vrf3W3JN4aWV6P6k3K7PySiOpjuBgihUI/dbPX
	 PuRUElI26XdCWYQinnZ+G4Xz+crgHHwItcgPR2G+s6DcGG/2AiM7P26dR7ek4uEpwTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=e78hPfmD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBFA606A32D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=e78hPfmD
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1979897a12.0
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 08:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747704; cv=none;
        d=google.com; s=arc-20260327;
        b=bQp8rkxXpGL2ZhC9DlD+2N6Q7C+DgWCrVCx9px1yieWCfkIIomOr9HBWSNuEPR6ape
         0/Tky8HZKVPtQ+krNXFAJLOZllCTgFRgcoxzjC9MULv4jjheyiJJRnM+/ORV/hbbvWoe
         XW9SeHADTx1r6O53egVNou33BYaq+f4tIpLzZKUKMxcR7erwMIGq5fYYqh8VGryisTq7
         lv3mwo/RD4N6ErPxdXWv6FZQo1rOQ/up+H/Af3mfsI0JU8M9HeeAYSRc2kODN1bqCpUN
         4Jga8ggpjYWbvYwuejJJNKXnuhos4EpxUQeawjslz4Pn484WwWjplbGvsC7siE6K88IO
         DZHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BAr9Q535h0N1sZTlYowJgIBVwIzS+KLBRxIdyoLAKoQ=;
        fh=Je+XfjZZELYMeUFG782y9M4oZFPTVtwBgMoamcbwTg0=;
        b=MXc9wgdZFsI8y6gBuIfeuuzjE6MAi2cNRp0Nqp6O8CKwl/qny6N4xCnIpk2vEJhI+N
         kdyGSUTDycFE9qohrBnLovksiKgG/nJqW/9C7puPeotkP2hdwQ/xDsboPXQXbLaEnSsf
         Th93i3pJ7cJjm2ySoqJD2vA0XG5WtMAN1HBQlntn65WSlN6FoC5WzqngLU8OopUu7rYe
         LnLPjlyGkXjujDQgRldavDw8gQzsZNEqRNs/XS8yX3d8ROjS6jF9OfkgY7W5B9+pPeqR
         mRjvO9Doz9t4j7xqnI1x8+6UoaawuslkWQEnukaFW3A8XRHfPJF2hAJi5yKG1bFQO7T9
         bOiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796747704; x=1797352504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BAr9Q535h0N1sZTlYowJgIBVwIzS+KLBRxIdyoLAKoQ=;
        b=e78hPfmDGbFwEablHU21A/dgDIPuM32ursK12N6kOGVbTvX2QStS4KZV4YfH+2ijZE
         FCOma/E+oaEDhVGQeteJoi9sOprrjhaqCv/ywKsrr6ckDhCfGM35SrkYMNcwxb/rPbkm
         s0fqoozfsdqZrgZJtLAjNqHnQ3RDOi+9DoDQY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747704; x=1797352504;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BAr9Q535h0N1sZTlYowJgIBVwIzS+KLBRxIdyoLAKoQ=;
        b=UmNRllMs3ZDjMKivWyfvZZo/1HWEqdHgf0CjD9vBzCvhrxl4UqcbzqLdNlAJKUhEXu
         g3Aik5GK1nCsa2IqhCvz8q+zChH1Wf5RttqDo8VnxaLeK9MSr1XTk1B96Ozk4L0IvRko
         yw6uefla1R523k8JiiYR+kAMEUFooRCH/AGmoQhQVdSDjVw3aO/Xk79MOKS5a+3iNp2F
         UhYk73CjX1w88G8Aummp7ZJML6jQnTf6JSJ02IZZr8VYE1ST4QAdlNj/d3dJ2OxPNojm
         /Lk6j6O3q4vvXFflD6s22buSUfSvOHsj35HJ/RkrXh4FXAq99bOzNH0jUy/eJWK1WnN1
         aw1A==
X-Gm-Message-State: AB4q+uGacw3VzKvaTFB6mM1pIUHx8Fe8ZJOByihRH5V0db/4yiCIiOly
	qJ3VG3bJ8VOoH59AlHzEVyS9kBA0b9q/f77iYh/fyQuuKHJHqpbst9wPgoth05jbumby+pTspPL
	u2A3S3aHHN05ENpxcKkEri+bLwuD9hT24LQnFJqDtWeOyhCcgY8zTYjssZCRL
X-Gm-Gg: AZFdTZe3VnioaYvOgA9ZXTDT3TU0JM1m4GSgH2Gj4Sh4tWpNTMXe5/Anw7nP0sYgth7
	gKH7n2gVC2BX+4F4b4hkd6LzgZCwCF/TZ6bD3ANiViPj6YMCvxA51ML77zAl2AyRZHHEHxohcSV
	yfB/USP8B764PQM1sKyH0CTjZPsv91pWua1d2xfUZ+XNWjD1ev4vTOfvtbbCANvaQSkTejnwqmP
	QL24TvdYK2EwfW/sdW2vXu+g4xg8SkJdqgJ2Qu/9fYcIGOZFEKuCX1MYVzDPCQhfw5vfbfhPPKc
	GKlkDA75IQlMbSB3bCuecQIATp9NuU8KZXKzfxYjTDWuChAoL5XCMkRiutvbXLtVz/ENmlUKdoS
	OIlnIAUL8i7IA62xYu9TU4WPJMufEafFfjaO/D4fYKgz7mSJYPMSsAXheeUVIXZ/mDXV9eSR13u
	YpEbeE4y3T+9tijm2kYrWV/yKFRmidv8OwhYjzki/n+zaP//PVUhxwR4Y=
X-Received: by 2002:a05:6402:c9ec:b0:6b7:fc6b:a041 with SMTP id
 4fb4d7f45d1cf-6bd6971e5c7mr2443676a12.0.1796747703641; Tue, 08 Dec 2026
 08:35:03 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207121006.2416725-1-piyus@iiitd.ac.in> <sashiko-outbox-256411@kernel.org>
In-Reply-To: <sashiko-outbox-256411@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 22:04:51 +0530
X-Gm-Features: Aa3M54oOM6s9YJBwl9haOe_TY2t0QJ_Nb0UHtmGzIUr3D0nnB2nUPtDgcWPzGQI
Message-ID: <CADq=QSx4WqgQQdRfGXoayCuFRjHK4ndxFKnNUNse+0D9x+_oZA@mail.gmail.com>
Subject: Re: [PATCH net v3] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, the double problem is real. We sent another version in which we
exported a new routine rdma_destroy_id_and_clear, that clears i_cm_id
under a lock, which prevents the race mentioned in the review.

https://lore.kernel.org/all/20261208162436.291968-1-piyus@iiitd.ac.in/

Thanks,
Piyus

On Tue, Dec 8, 2026 at 5:41=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net/rds: clearing i_cm_id before rdma_destroy_id() can
>   double-destroy cm_id
> --
>
> commit 2e28b8f4506924eb0b169e18052c9c407ebf81c2
> Author: Piyus Kedia <piyus@iiitd.ac.in>
>
> net/rds: do not leave ic->i_cm_id pointing at a freed cm_id
>
> This commit clears ic->i_cm_id with WRITE_ONCE() before calling
> rdma_destroy_id() in rds_ib_conn_path_shutdown() and on failure paths in
> rds_ib_conn_path_connect(), and updates the FRMR paths to read ic->i_cm_i=
d
> once with READ_ONCE() and check for NULL.
>
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index 16bfeaaf3b974..7a79fc1b87aaa 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
>
> [ ... ]
>
> > @@ -1178,7 +1187,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >               if (ic->i_recvs)
> >                       rds_ib_recv_clear_ring(ic);
> >
> > -             rdma_destroy_id(ic->i_cm_id);
> > +             /* Clear the pointer before freeing what it points at, so=
 a
> > +              * reader that loads it from here on sees NULL instead of=
 a
> > +              * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_fr=
mr()
> > +              * and rds_ib_post_inv() read ic->i_cm_id without holding
> > +              * anything that excludes this teardown, so a reader that
> > +              * loaded it just before can still use it after the free.
> > +              */
> > +             cm_id =3D ic->i_cm_id;
> > +             WRITE_ONCE(ic->i_cm_id, NULL);
> > +             rdma_destroy_id(cm_id);
>
> [Severity: Medium]
> Can clearing ic->i_cm_id before rdma_destroy_id() cause a double destroy =
of
> cm_id or a NULL pointer dereference in an in-flight RDMA CM event callbac=
k?
>
> rds_conn_shutdown() drops cp->cp_cm_lock after setting cp->cp_state to
> RDS_CONN_DISCONNECTING.  During module unload, rds_ib_exit() ->
> rds_ib_destroy_nodev_conns() -> rds_conn_path_drop() overwrites cp->cp_st=
ate
> to RDS_CONN_ERROR without holding cp->cp_cm_lock.
>
> Because rds_rdma_cm_event_handler_cmn() only bails out on
> RDS_CONN_DISCONNECTING, a pending RDMA_CM_EVENT_ROUTE_RESOLVED callback c=
an
> still enter rds_ib_cm_initiate_connect() while rds_ib_conn_path_shutdown(=
)
> is running.
>
> rds_ib_cm_initiate_connect() relies on ic->i_cm_id =3D=3D cm_id to force =
its
> return value to 0 so that rdma_cm does not destroy a cm_id owned by RDS.
> Clearing ic->i_cm_id before rdma_destroy_id() acquires handler_mutex brea=
ks
> that check:
>
> CPU0                                    CPU1
> rds_ib_conn_path_shutdown()             cma_work_handler()
>   ...                                     mutex_lock(&id_priv->handler_mu=
tex)
>                                           rds_rdma_cm_event_handler_cmn()
>                                             ibic->i_cm_id =3D=3D cm_id
>                                             rds_ib_cm_initiate_connect()
>                                               rds_ib_setup_qp() -> -EOPNO=
TSUPP
>   WRITE_ONCE(ic->i_cm_id, NULL)
>   rdma_destroy_id(cm_id)
>     mutex_lock(&id_priv->handler_mutex)
>     (blocks)
>                                               ic->i_cm_id =3D=3D cm_id is=
 false
>                                               return -EOPNOTSUPP
>                                           destroy_id_handler_unlock(id_pr=
iv)
>                                             kfree(id_priv)
>     destroy_id_handler_unlock(id_priv)  <-- use-after-free / double free
>
> Because rds_ib_cm_initiate_connect() now returns non-zero, cma_work_handl=
er()
> destroys and frees id_priv and releases handler_mutex, unblocking
> rdma_destroy_id() on CPU0 to destroy the freed id_priv a second time.
>
> If WRITE_ONCE(ic->i_cm_id, NULL) runs before rds_ib_setup_qp() reads
> ic->i_cm_id->device, rds_ib_setup_qp() hits a NULL pointer dereference.  =
On
> the same RDS_CONN_ERROR race, an RDMA_CM_EVENT_ESTABLISHED callback in
> rds_ib_cm_connect_complete() also dereferences a NULL ic->i_cm_id.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207121006.24=
16725-1-piyus@iiitd.ac.in?part=3D1
