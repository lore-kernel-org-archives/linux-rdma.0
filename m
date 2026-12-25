Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230999;
	b=YuPHcRNCKuq+4tFztDoxd8EzY9oqgljyVyldj1bMJdaWORqoQl1qAm9T+bCiCVQozBh6
	 Juz5eLEytiNmG+IgmjiN5QjSvweAcYIpfLvnCIszlIE13d4amWqZbY25V5B44BQHT5mPX
	 iMRSoTWsaQHqvHN/Ptevx7F4kA073kkH4dzVngZaigoIG3Ll0m/mSKas5ZMttgPfte7XA
	 samM9jiOld4SJmFnOBL3VDEKOYA68JU/UCdf3bDP0LkF06rsHx8x6DbgsK5AjcxZIHw0E
	 /7R4cXSCaWy3tgRe7HSHu6TDR1BlDVzphgu0bnkUh/MiuNBnpOiyaYFZMr3h/bBLhkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hPN86m2OiM6qgJbO8GSZpkOO+w9l+fs4YX0Esm9n6sE=;
	b=bu1IIZA9pQUJZ1SrSx+Iu2eTP88Z5umOV/SA+G2aaIjwjC2/44Cn5tkJS3zBF4ZzfWNe
	 E/rA9y4exZpOn/L0myQ2aohazJccx/giWQHIbTw54OwZFsXsTKkDMfVuavwV2lqtMbt5R
	 erPC4B1bWQeWQsgFI1bBvvUJ8H4dPHSow00Q7xw1/3g4OBImElKyPsGuQO4x2ttvAE6Q8
	 Za4gmLLXlMwQdbzodQI1bZy5pOy6+QPbgmt7WzZbcBFseZkqZIeWmL5K4+sThgbzsCWh0
	 Rvtn3/dAigL4btkdBNmtCER04BkD1eCdjoPWv03oe4pcx7H1nRMkjsYUeULL9YP2L8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CklwQ09i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1E6606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 20:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CklwQ09i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74101F000D9;
	Fri, 25 Dec 2026 20:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798230999;
	bh=hPN86m2OiM6qgJbO8GSZpkOO+w9l+fs4YX0Esm9n6sE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CklwQ09iPoVzHRVAnzXpX1xp49NsWRwfCg8qqVf83r935rgAyhRjrx9NfKsYlpZ+n
	 N9C3uryShdFKsazaaV25GLQYop5yoIWYSsRDtXx7AWCPS7R+5hFTvEAOqPZZfGq0PD
	 YmgOQt1kdYbhYdMkAG6JDH1yxOhyh7AbvrTi+ktvEhUfSrImCYatbHmcSuqF+cIoK7
	 zpEdDiziPxFl7i9TabOk6CE6GjE2vUP1pyKeXdhJMZ4wVTNdogkw/YNQiBLl2P16O3
	 G6UD6R2E5vyksijdFR99bU1JtKO8yp9hCD8uP+FuhO1cCPK8iHSC/4c0jaj2FPzuVn
	 zECPdwZ85ZNQA==
Message-ID: <sashiko-outbox-288442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next RESEND 1/3] RDMA/rxe: Restart a read response
 whose first packet was not sent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261225195008.54115-2-evanfengff@gmail.com>
References: <20261225195008.54115-1-evanfengff@gmail.com>
 <20261225195008.54115-2-evanfengff@gmail.com>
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
Date: Fri, 25 Dec 2026 20:36:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] RDMA/rxe: duplicated rxe_recheck_mr() lookup in read_reply()
- [Low] RDMA/rxe: read_reply() opcode check diverges from
  duplicate_request()
--

commit b9b454fd2d6eff9f7a12b7185ca4302367a049a1
Author: Yifan Feng <yifan.feng@bytedance.com>

RDMA/rxe: Restart a read response whose first packet was not sent

This commit separates opcode selection from MR lookup in read_reply(),
choosing first/only opcodes whenever res->read.resid equals
res->read.length rather than only in rdatm_res_state_new.  It also skips
rxe_recheck_mr() on later packets when res->read.length is zero.

> diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw=
/rxe/rxe_resp.c
> index 1e6622ce21586..b8abbe4e297d5 100644
> --- a/drivers/infiniband/sw/rxe/rxe_resp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_resp.c
> @@ -971,20 +971,26 @@ static enum resp_states read_reply(struct rxe_qp *q=
p,
>  			if (!mr)
>  				return RESPST_ERR_RKEY_VIOLATION;
>  		}
> +	} else {
> +		/* re-lookup mr from rkey on later packets of a non-zero read.
> +		 * This can fail if someone modifies or destroys the mr
> +		 * since the first packet.
> +		 */
> +		if (res->read.length) {
> +			mr =3D rxe_recheck_mr(qp, res->read.rkey);
> +			if (!mr)
> +				return RESPST_ERR_RKEY_VIOLATION;
> +		} else {
> +			mr =3D NULL;
> +		}
> +	}

[Severity: Low]
Can the MR lookup block be simplified now that opcode selection is
separate?

Both branches of the rdatm_res_state_new check now duplicate the
rxe_recheck_mr(qp, res->read.rkey) call and check zero-length
differently (qp->resp.length =3D=3D 0 vs res->read.length).

Collapsing this into if (res->state =3D=3D rdatm_res_state_new &&
!res->replay) to take qp->resp.mr, else if (res->read.length) to call
rxe_recheck_mr(), else mr =3D NULL removes the duplication and unifies
the zero-length check.

>
> +	if (res->read.resid =3D=3D res->read.length) {
>  		if (res->read.resid <=3D mtu)
>  			opcode =3D IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY;
>  		else
>  			opcode =3D IB_OPCODE_RC_RDMA_READ_RESPONSE_FIRST;
>  	} else {
> -		/* re-lookup mr from rkey on all later packets.
> -		 * length will be non-zero. This can fail if someone
> -		 * modifies or destroys the mr since the first packet.
> -		 */
> -		mr =3D rxe_recheck_mr(qp, res->read.rkey);
> -		if (!mr)
> -			return RESPST_ERR_RKEY_VIOLATION;
> -
>  		if (res->read.resid > mtu)
>  			opcode =3D IB_OPCODE_RC_RDMA_READ_RESPONSE_MIDDLE;
>  		else

[Severity: Low]
Can checking res->read.resid =3D=3D res->read.length emit the wrong response
opcode for duplicate RDMA read requests?

duplicate_request() accepts any subset (iova, resid) within the original
read range and decides whether the replay starts a response sequence by
PSN, not length:

drivers/infiniband/sw/rxe/rxe_resp.c:duplicate_request() {
	...
			res->cur_psn =3D pkt->psn;
			res->state =3D (pkt->psn =3D=3D res->first_psn) ?
					rdatm_res_state_new :
					rdatm_res_state_replay;
	...
}

A subset duplicate read at pkt->psn =3D=3D res->first_psn with
resid < res->read.length now gets a middle or last response at first_psn
instead of first or only.

Checking res->cur_psn =3D=3D res->first_psn instead would still restart a
failed first packet (res->cur_psn only advances after rxe_xmit_packet()
succeeds) while staying consistent with duplicate_request().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225195008.5411=
5-1-evanfengff@gmail.com?part=3D1
