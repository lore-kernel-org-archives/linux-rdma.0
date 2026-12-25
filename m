Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221011;
	b=2bwggeT3KOncA/YTsMKKo0an5GQubSd271WY19QzAppk96qr48Qumcia8IZFSroyUZRp
	 snDP40sKlWXXDLDbrPGFj0dJ71zXJw2L+7Re9vv/2O2vubTHYosQ8TsaWvwg0zkz4HVIL
	 uD/MqpBwVo64a2M7Af4HtEcRUf97m5gteGVDXxKxWdUL960ykrvOMCt64K8exVUq+4zSb
	 4j6badqSninZE5fIH4Yz6InUNsJzgVH5ao8lEpPrRtPjAKkXdPxAD+dJVa4s4Oleq3cpM
	 3TqRoJljp5Fi2TnMREHdPmPc34nY3NXGYZ6+yAZRMgs9uyEpK+QkGGMK4tCYY2/Gsbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cAvFVNHlVLYL/JbvNrylCZWIzZS5k7kVN+IRJKdWyFs=;
	b=HFHieivXApyDvK/PNvCD6uXuf6CfIpVCB3hdwquGnpv2gzN9+HGu1ok6jlOI4kTc89tJ
	 QD/nSdyMiZ/bgNLEZJrGNoqlRzOIN1N9u7Q+PZbisTKZz6BqzltHTK4cz55VcTwr3Ixhp
	 UzEQyrXBoA6NbJcWLpkWjhoQTIoRedSK5XZgExv0ytu/1T0b1YKDI1iFAVGU3QnAANlUs
	 8vkvET1sz/bsqoRxoINbcEvo7zruFmipR0DhtTMJZ2wTSl1eP4iKi8femG4W1FvmysExq
	 ovmflqXhNVJWDr4c7tr0caolZSuL4eWrZz/pApzJqoNmjOAGzcok98iGLWxcD10ob9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIEapMXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2155606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 17:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIEapMXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86FC01F000DA;
	Fri, 25 Dec 2026 17:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221011;
	bh=cAvFVNHlVLYL/JbvNrylCZWIzZS5k7kVN+IRJKdWyFs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kIEapMXY4DLF/zxrJcz3JphlTt5AMhxrGT1NZ2zEjZVIqtedvPNu1V0wwHCkFE18I
	 pisKuFY/xOfY625F63y7DlyqO4v+qPY/oxkbZPhN8dUVSI5N/baWbueKa9rybESuHO
	 wX7k/x5PW+UOFkwN0EWitf2HUQ1jOwQMefD2EV4C/WstjgFut+aWQqKpbbLrlQUayB
	 nhrX1b+m1M6Gn18pqwMCzDAdRaDqwG8xhCqKTXcTyL9X2AowroePlyHjhGJBpY582N
	 ngHJoNU8LkbMs8g4mPJCIYjdglYBz1gJltNANyJjLeur4mbBT8MjrIonJ/vCCDTwQr
	 b8Mg3N26FBO1A==
Message-ID: <sashiko-outbox-288378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2 0/4] RDMA/siw: complete each READ exactly
 once on error and close
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
References: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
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
Date: Fri, 25 Dec 2026 17:50:11 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-siw-reject=
-hdr-v2-0-f1aee2357498@jamessawyer.co.uk
