Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630270;
	b=umqkJZUGA6A25e5psA3TVY12jSCEtxrgyq0FWweVUMF+yk8Xtt6WduYFVx5ZwVOPiaXA
	 BpCDyscNoGtQmIGnuPI8W1UmIhW2B+jYsmiUo66yC/GBCvTe+102KpiH1RJHFEwAhdvEG
	 jFFjHyvlYDUO7lpQTWwgQz0U8+bIuBFCFzScy3vBPM8XL5bptBd6o6OBpcUOtXZpsAcLL
	 Vq21bEw8HGJPcncEx8LK9jKVgJ6eM/z/jIct5Bl/N5OsvaQAH/zIbdBc8ZdSKejZSYz0y
	 Yd+2EXne6l3AsF53IcME0k4dp069fSZ+N1ck1HMuoPxMAXT554G4YP2huf8dKskmxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F+0xymMkUU4mBzwt4s6bZHEwIBmACq45o2hMRIlMv4w=;
	b=TPrC3Ff+FLWuDunxjda3fbZHZhrpvMxzvzpqJCH4//9hcs+4t9og8FvHGS+H5JdrHagM
	 QNkQr5sqB0vudAJVCxYxLSsMet83g7A7ad5a5Rc0HFrPF/8KQv1wwyFGjSMMQ4BQziHhG
	 7qf+XqKJbkSUzG4oxpU6Q6GuIPcD2SkRPyc4bnhaKyIF4fqoZNQBygx9gtESfaDu9as1e
	 Ku4CCtKmw4JdQEA1CTwP541wS0xPa6UarjyONfc5Rm2sb2DODvXQ5+lKRq6nwWq0AgB3J
	 KjssMYCXmKm38Zl7kee42gI1gwt5lWY+S7LBNCbXmh0+1u5A3bsfi7nYEOj5NCvy6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/GT153F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFA3606A331
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 21:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/GT153F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0A851F000DA;
	Fri, 18 Dec 2026 21:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630270;
	bh=F+0xymMkUU4mBzwt4s6bZHEwIBmACq45o2hMRIlMv4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N/GT153FhwreijVyIPrhzj1/ehKFCySAGDTWWiHnoE5qzE4g28fhaGxuD8Fhd/pJk
	 39TWreInsVTZacI5DE4zBpioiv2BQsyG/A6nMogVQ7u+/DM6zzPuwnXkpCjhwYxQ/j
	 BRCvNPctHq9C6+LBL46Pm1zslnz5SiaQ1cHLiFBRApwvKM/zAQ8p1kbwYDdRLwS2jY
	 U1MB4dzE7O77iEH3qgjKYZxoQYRqKfiMGQf5wBV307tAAtgumQkXgH6aYGWvPBq+TB
	 WKh3RAFBLR8QIuwxp5fObK3Zf20ClxCxjemjfWY4XSNxV32GlsJkAdVr/lxpRvS4OM
	 NK1qNMgUeXfJg==
Message-ID: <sashiko-outbox-278710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 0/4] net/mlx5e: TC offload with IPsec packet
 offload in NIC mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217214412.1857499-1-acassen@corp.free.fr>
References: <20261217214412.1857499-1-acassen@corp.free.fr>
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
Date: Fri, 18 Dec 2026 21:44:29 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("net/mlx5e: TC, add a table for IPsec decrypted packets"): 1
  potential issue (1 Medium)
- Patch 4 ("net/mlx5e: TC, allow filters with IPsec tunnel mode..."): 3
  potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217214412.1857=
499-1-acassen@corp.free.fr
