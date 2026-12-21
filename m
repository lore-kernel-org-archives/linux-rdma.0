Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839039;
	b=kUd1m8RWXft/Jq6xg+pBL49NDrqJPDbS1ZIQUdoSNs08Mfg2DQBcCAF8F2nAyZhgX2vS
	 FEhQArvzqEJQsFUw/RdDbqMBJZR4y1GU+wg5z/dkROJUSeAeRXIIiBEoni6XUHDs80Ev9
	 BBhVJKsuPZZGTRHhgLePvNwbMec36FtAa/OBfWFN+yNVjpLyFRw8/QVN334YONigThS4Z
	 5MveSa8Nyb19tVlcGDBITdaLhV8ba51C+nAPWp3tY3uBsjWpfBQ0AknlHthwbsqP/YtNH
	 sWD2lcOkvjXE7ENAdBAFiiclpoq+KgpGMdZi6aHR95UZu2x11Yd+nZbwgLEhROGoWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839039;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4KkLEa3Hc+MRH+M2fK8VmUgkrhTSADePncwq2L3xs0w=;
	b=zv0b4QCRSB/+23QN4Gw+GKiPkkAqbC9vLFXhME0hUgtKL6tK5jdNXt9gVi0bFSCJbwv3
	 fMz7IxbsvRkcOEXEMvTXFPyN6mPliPhpipMfHQu6kXRGLydphO+lt/Cg4nae5cFIaC2Gd
	 d7OIY4HlQWe9zu+f3juViO/olxNMOPr4BltNIusUTP74zLZRT7tVQrROrd6ylSTGI5nb0
	 RUsZO4yJrIQFJyew9uTHMmnUuKaM7qCGI4b4r0pNxzbk9eF++eCbSwYukd44vUDgo8R6c
	 R6FGeqgXRnWsS/GYQSbonOO8QH75Si9pb5UCFn6WKRbiOlt9sw9S/CYmvFoeB26lcoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z17UhPUI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B5C606A31A;
	Mon, 21 Dec 2026 07:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z17UhPUI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9721F000D9;
	Mon, 21 Dec 2026 07:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839038;
	bh=4KkLEa3Hc+MRH+M2fK8VmUgkrhTSADePncwq2L3xs0w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z17UhPUI1YscIKFOyf7cZgu2WtgQjxdNBe4XSJgRORi2gIdrVetrwCBoX9Ay2rLAr
	 pGZ3zogrsxdqLUj4TFVgV9aEQgKXYWnXeHzx6creKSY+UiSDqAj2fDk/m77F0IxLRF
	 ajTlwuKENJBPV/oDnD1XsSMDAwdECjSqJ8PN278v9crfA7/iesaiByCzBNdeQqSBXT
	 q3sjE7OTfCfBErJj+510JEQHO1CI1w52+jFhT1KHsbbwlxpKbCfBiQW9nLZAtXy4kE
	 BQoTI6F88r4EfZO1Si7zRmtrPNzJTHKd4UINUe1psEZOabUErjnN8JIYCRjOv8fwmO
	 zIEvFl3q6BnKQ==
Date: Mon, 21 Dec 2026 09:43:55 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next 0/3] RDMA/rxe: Fix a read that reports success
 without its data
Message-ID: <20261221074355.GB15982@unreal>
References: <20261220234734.16951-1-evanfengff@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220234734.16951-1-evanfengff@gmail.com>

On Sun, Dec 20, 2026 at 03:47:31PM -0800, Yifan Feng wrote:
> 
> A soft RoCE RDMA READ can complete with IB_WC_SUCCESS and byte_len set to
> the whole transfer length while none of the data arrived.
> 
> The responder is the first half.  read_reply() leaves rdatm_res_state_new
> before it sends the first packet of a read response, so when that send
> fails the resource keeps the state of a response that is under way while
> res->read.resid and res->cur_psn still describe the packet that was never
> sent.  The next read request at that PSN is answered with a RDMA READ
> RESPONSE MIDDLE packet carrying the PSN of the first packet.  Patch 1
> chooses the opcode from the data that was sent instead.  It also keeps
> the memory-region pointer NULL when resending the response of a zero-byte
> read, which has no valid memory key to recheck; without that the same
> failed send ends the read with a remote access error.
> 
> The requester is the second half.  check_ack() returns COMPST_ERROR for a
> response packet that cannot start a response sequence without setting
> wqe->status, so do_complete() reports the IB_WC_SUCCESS the work request
> still carries and make_send_cqe() fills in the full byte_len.  Patch 2
> returns COMPST_ERROR_RETRY there, so the requester can retry instead of
> completing the read with the unchanged success status.
> 
> Six more paths of check_ack() return COMPST_ERROR with wqe->status
> untouched, so a peer that answers a read or an atomic with a NAK
> syndrome, a reserved AETH type or an unexpected opcode ends the work
> request the same way.  Patch 3 sets IB_WC_FATAL_ERR on all of them, as
> the one path of that function which already does.
> 
> Reproduced with rxe on a veth pair between two network namespaces, with an
> nftables rule in the output hook of the server that drops the first packet
> of every read response: a 64 KiB read completes with success and 0 of
> 65536 bytes.  With patches 1 and 2 it returns an RNR retry error after a
> finite retry limit, or delivers all 65536 bytes once the rule is removed.
> A zero-byte read also succeeds after the drop stops.  With 5% of the
> read response packets dropped, rping finished 2 of 5 runs before and
> 5 of 5 after.  The paths of patch 3 were reached with a responder changed
> for the test to answer a read with AETH_NAK_REM_ACC_ERR and a send with a
> reserved AETH type: without the patch the read completes with success and
> byte_len 65536 and rxe_comp.c:899 warns, with it both complete with a
> fatal error.
> 
> Tested in arm64 QEMU with two rxe devices on a veth pair, with KASAN
> and lockdep on and no report.
> Found and written with the help of an AI coding assistant.
> Yifan Feng (3):
>   RDMA/rxe: Restart a read response whose first packet was not sent
>   RDMA/rxe: Do not report success for a read whose data never arrived
>   RDMA/rxe: Set a completion status on the remaining check_ack() errors

I don't see these patches in the ML.

Thanks

> 
>  drivers/infiniband/sw/rxe/rxe_comp.c | 17 +++++++++++++----
>  drivers/infiniband/sw/rxe/rxe_resp.c | 22 ++++++++++++++--------
>  2 files changed, 27 insertions(+), 12 deletions(-)
> 
> 
> base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
> -- 
> 2.39.3 (Apple Git-146)
> 
