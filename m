Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231010;
	b=uYBRGuM0muZhnp9YSGdWNDOe9x/9EA8ZQFQpk3eS0PRCgHdC9CVCFVuCOhEB+uPBSvxl
	 dgiH9thVOzoz482Ji2Ash6+DNjrsxAWqsqbcsaF3P2nXU9n3mZMUKq1Uu9BbK7oXxWX3x
	 Nin8FZH/xGFBrb+0muPDXR/2mXJUHVcJbhmdZBxOza2JWeSGwkU2QGZN7YW4uRpwJJjL8
	 K8VTCLLgM6CVzL8vWCMCiveaOL261Af/fijTk53wa2OsUuaDS7uP5bgaYhETT0PQgFynV
	 uewSwoqN1aKrDCCNPdLXlYxxOo2a83WT7NjZnfl+bMquNhuIu9R8Zl5hNdRVX2FcmUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bVimjM2/IYTx9PIuzBDrh9rhMx+5iqWrHfpjmkv9Rgw=;
	b=yAnxn2kw59XWEuH0PTDXl4cqd6A63DrMcneRNuFNEXU0i6Nss/AWeGZKQmd9sIMGpH7S
	 6Is3VfEhs/RRyy+cvR0P5kaAh0+pCw4WQYvfe7x35bpniDIeKzYnoJ4DwDnLNmRRLrA1U
	 /iaSWd5JXeLu4G4407aY1d8A3blplMu4at/kkzWOzHTCxdTk3IVZTuoc2iMVSbSVY3W9S
	 d1HpiSbiKdz2+w11j2/9HzWl1+/coZzKo5qOjXzgG4OrXE+p4Uk9zqIL20TQWTBGkpA8a
	 BCT7E/oWRN3fZHN15jug5Ro7/SnOExX4RNXH0bZEO3dBdmXBjZsE1wxgQZQMSEmrzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEBfydnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BBD606A33D
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 20:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEBfydnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052D81F000E4;
	Fri, 25 Dec 2026 20:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798231010;
	bh=bVimjM2/IYTx9PIuzBDrh9rhMx+5iqWrHfpjmkv9Rgw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEBfydnQf6zA+ofM5WYzUPC4EX7+30NBakBxdjtSqBl9wC/PiWXhWE3UZwGaqzT+B
	 8OKOo8Sb2YjMs/hIXihSAf/I1mQre+WebzX3Fgqm5RmGbmmDYtzY7okPmiJ2jRPxVQ
	 2K+fI6SqRBWl07D8rwIV+X4IJL/xRfw18mi2rpAqZrBN6bJDKTds+f1LX4P5wkUZrB
	 oky0XGt1QzzcSdKJJGRfiCiNXiVMmuVYI08snpV64UWqKG769M/pJCnV+9jkNdmGg0
	 UPUVPsj3FENTP98nCLI4wyTbOsGat+LVNad+o/d7OxrypqUbg+2gUfiIKLiEeTQD0H
	 6CmUC3oR6qnlg==
Message-ID: <sashiko-outbox-288444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next RESEND 0/3] RDMA/rxe: Fix a read that reports
 success without its data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261225195008.54115-1-evanfengff@gmail.com>
References: <20261225195008.54115-1-evanfengff@gmail.com>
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
Date: Fri, 25 Dec 2026 20:36:49 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("RDMA/rxe: Restart a read response whose first packet..."): 2
  potential issues (2 Low)
- Patch 2 ("RDMA/rxe: Do not report success for a read whose dat..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225195008.5411=
5-1-evanfengff@gmail.com
