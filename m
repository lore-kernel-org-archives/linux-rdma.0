Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604840;
	b=yYold/koZN2EbbtWPuh5BT1JN1BCIU42fooQ2Zh70Izdpn4iQJZ1eKh4E9NXGAj80u2T
	 eqVc3S/Yb5+5vN8Yv4GsblpMSym8udg6/XGoV69SAahmMJ/g7AUGsChVxVpnAiiP4NHDq
	 tXxbdsd/i8P6N/l3ZU8wJfN9wogywlVQvbJTqJB3tx1H05n+vshQIVoSujFE7bP9Y7FCL
	 a0Hhiy88ebx+0YyOxvZjp0pgQc3Sd/yn6qh1GVfweAxqTkCv1kMLMvkTTWiT5AJerGCv1
	 TuzrsnSQyD4wjCAe/QXo/VsDYQzKMcyAYoA+Or/lkchhm/Ovpsqv/GwYmOHX6nBWNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fB/iR2rGNJA3UkScY/6j2PLrnUhhwvprWtTrVe4Fvcg=;
	b=BUCEmWm4aFL4CA4HtxDFe1u+73171smZUHTIbhRJEO+UP/oNJeN5u7Kt5AHYqH6+aPw8
	 QJqDcfbtbN4MI6uhVdEZKQlLv9MyJqey7JdUtEUboH+scjjn/1oPGDXrxRfj4VTz8vhUm
	 TQ/DIgzDUfuCwZHgRKLT6zTGt5MBGNn6pseDPLO/cay1rmANJH1elkTdEb/TZ4Px8uogC
	 MLtA0KOKROUuE14mpVfHE1lZH8gG09fFm6N3PipjX9yMcvofYgmIyaL6Wgh/YfXUcJdBu
	 pw0jP0Ej1UHPLN2U3ni41g4bja7apSoeaQxH0pjJBueRStl56lJ+R7NFo9Pe6NBC5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F8qNfz/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42900606A33A
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 14:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8qNfz/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7CCC1F000DB;
	Fri, 18 Dec 2026 14:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604839;
	bh=fB/iR2rGNJA3UkScY/6j2PLrnUhhwvprWtTrVe4Fvcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F8qNfz/KlJaQ1aPBwQ3TyAuTv7QNwhAd9w3ot1GtCo2YEO18ehNEj5N7wIunDjUAP
	 HiDqtaQ/vVmS2EcECW2/ko8F78TOuBw7Wad7++JWv/FTtHKizkVFp89OTMej7uFGUF
	 6DeodeAQqHIE52u4Wj4Ydc8nY2zcCt3OVa8YpgCyV2PSh6sgVAjFbDiD2eCHnRObG3
	 6txEHxPcPjo6YfC1sTs3bTrHe2QbngHrrg1RVCvjNxyp0XfTCm+kRRS1MfdegCtH4h
	 8GbqiG6pwXFlnt4ww/r3p/1wVxr/2Aob1I5f3fZefEkv1Dt64d4neqP2Xa/O4mYVYp
	 gv05pNDlY0nKQ==
Message-ID: <sashiko-outbox-277949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v17 0/4] net: mana: concurrent HWC requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <hwc-v17.47d894491436d81db492091cf21791e8.0@linux.microsoft.com>
References: <hwc-v17.47d894491436d81db492091cf21791e8.0@linux.microsoft.com>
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
Date: Fri, 18 Dec 2026 14:40:39 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("net: mana: track when the HWC has been handed to the PF"): 1
  potential issue (1 Low)
- Patch 4 ("net: mana: add dynamic HWC queue depth with reinit path"): 3
  potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v17.47d89449143=
6d81db492091cf21791e8.0@linux.microsoft.com
