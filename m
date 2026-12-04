Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375723;
	b=sBEPozZupYFbNCyp8U3LzpQGKseH5DHkUGbzeJ9FPI0xRfSuYGZxWSgb8XcX4ijEWBSJ
	 JQRIIcfsuldDwHAcK58LWmCXSntu2c9ybBaENfYnNlP6aTS0pbZnCWluiVEi24nXXKAgc
	 sN/CGdgwkyue52aaRkSYo/NWVzB/Q3A3i2O+v6NNuK8F7fFHilAnZwj/nrYdVyYCwJB01
	 ldjuaeidgUiBowc9xCXJTulp7CMLJ23Zq2qPsqyCQlWF1pfUpX7HI1nYcN1CuPZjM0NzV
	 /IoqMRhKLevmKSk+WJtxu2JKoIlaNwJG+SOyzpItfny3iOaHrAc6e3GY5puxNXB/N7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2BgdXUuyzQUQ3SpEQ27UHSuSDQjDwi5FeSAXkCZ6OCA=;
	b=Dd66SgUHp96iULR7JJWDltAAuDnwdMlyl6sPnfqY/AypTvW3JiD3HMXzmqbku5qP7I6V
	 l9TOBrS2NkTZ8NfxltRfRIyOJGl+xC1dF4qsSeFvBtCs7fhxNQGUfczSIF9SjzEpEroCO
	 MSvpQWWdP6NNs6CTTO0e/6xCCTN7SXRer9KchmDCZgDb2guqAoyPvXbWe5PvC+s4oCBre
	 YVJOVUtI9xi/fkf5U6zNgyYWTKvSussvqwkiFvjPs7hNz46H1kHEWy8+TWmDQMVeIuOiR
	 9x3ep/rabvsbS+9BpZ7cxIpPfp4CdGtHadno+wR5mRvjRnQpyaByeqfuFaqMkX5kVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cP6KC8tY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103A9606A334;
	Fri,  4 Dec 2026 09:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cP6KC8tY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7C81F000C2;
	Fri,  4 Dec 2026 09:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796375722;
	bh=2BgdXUuyzQUQ3SpEQ27UHSuSDQjDwi5FeSAXkCZ6OCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cP6KC8tYuwsZg3+ixD/QKF44JxNK+J/Hw7FNSPyYTAF0WDcYH9FfmhP6u2sJJ99XP
	 XeBYXI7cYCmrzX45DjHW3q08SPxv6nLzL/+xk3L981A5qsL/wG3Cj/Yd7LQYsittiz
	 /N3kJRdgWkhprZ4Oit7aR0e1VaxBv+p1IkTYvxkTMkG6S/ZYmSnUWr1PqReWlhBH33
	 mf9BntUMMq55LgrsfY1eI7IlnwoV71xCZneI96dsmpoFlMkc/gLb6mNQbopXlN76YS
	 vUzh1CrIpY/dxrBiWHuxO3ykZjXWM9nE5Drzsza9SrA+8GLGfdUzNZ3xoZVcS2ZNZu
	 S69iR8qp9q4aQ==
Message-ID: <sashiko-outbox-249480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 0/7] net/smc: fix the failover cursor switch and
 wrap rollover
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-b4-disp-ba1ad55e-v3-0-6834ff90c5d0@proton.me>
References: <20261203-b4-disp-ba1ad55e-v3-0-6834ff90c5d0@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:15:22 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 7: no issues found.
- Patch 2 ("net/smc: do not credit stale CDC completions after a..."): 1
  potential issue (1 Critical)
- Patch 3 ("net/smc: store each cursor once in smc_switch_cursor()"): 1
  potential issue (1 Medium)
- Patch 4 ("net/smc: fix the failover catch-up across the cursor..."): 1
  potential issue (1 Low)
- Patch 5 ("net/smc: order the urgent mark across the cursor wra..."): 1
  potential issue (1 Medium)
- Patch 6 ("net/smc: update the urgent state under the socket sp..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-b4-disp-ba=
1ad55e-v3-0-6834ff90c5d0@proton.me
