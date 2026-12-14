Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283840;
	b=ZHkabMxt/nphG9Ty/v90VWBmaPBda7H2hIbmz+H8ULh+UKMW1LiUg6CScoqJ27axbFwn
	 KSLj5lgx7AAL1FSNcedDbjfC15tMfYM7YV/azK176VRlhVGjE+BNWV68KH5lezR9UtpNU
	 6hhQor/ePLC0Z/k/a0kuILfqOvxOX3lCyQ0reiX9DzwXeho1YeEgaBhxKEc38NhSMSr4B
	 UOQhtbejj9eCsRCLwpLivcLvcMAhLmwKiakmLraEKd2biTg8Ru4okPPtNjCXJ8JXQxgPf
	 WqViOghXYakCIO9iU2KAHGxaJDbU/7x1f+K+SWdUijRKgJKMNmRC0fsqOzyTP66EE4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283840;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QmtFyFb3N9CddAQFAD95ppg9rhfbt7ldEOnb6lm6Tjs=;
	b=jzRaBMc/zELCeiiKr/PrQDVDDj+weWGUcb/3BOVOuD/qcXKaHw6Y9MuUO7kXIX04ga7k
	 s85T1DcDPLcYXbN5kdPj3kmWRFMAOrFOSsAF1Cy3vlbGBFcGd/V5HTLJb7RHxL5mzxAQU
	 E9OL/stjhNC9xhLJIVzOK5jhT2LeQG6QPVEPbDtiYGohpFUvazGhTHSCioR37bF1VdGHY
	 ZQifUr0vunsOq4voAWNRxKRNJnx4Y7dOrRZ0ZJM4Ubf0uWDFhA9w//4hJSsMFe8o72U+B
	 GWo3Wb1pDcQc9ZxgjpOj1f+4CL/z9LE3U7UISEiUh6qrEB0kYpcz3rlT/crHxT5hy8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DK/fVHIW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0D0606A334;
	Mon, 14 Dec 2026 21:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK/fVHIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C661F00936;
	Mon, 14 Dec 2026 21:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283839;
	bh=QmtFyFb3N9CddAQFAD95ppg9rhfbt7ldEOnb6lm6Tjs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DK/fVHIWqoe8RWUZWXTuphGpEobEJlVtHlc0lQBg4X3jjrxjQGdfuvRXWShgFyApb
	 cXu2/S36sFuHT53Gh09BOvIxibR4x1bB30MrWPkl5DF8AL3HefP4DLiDrktjYwt2ey
	 ak7Y7JwA+UFDPpeNL4nhvpk6THo3T1ktBkJfa8ZphFFd+ZT/BO7XI4ofU/QTbN+l2k
	 cC06lzAj7y7oRQLID9BW3/pI9rYKSpL+CjancRnLKO9CfeRyNTAiAgsjEuGLOPk4EM
	 Pg2cBGkMrYRVgogkf9KTwy7CbrbTFxYUAJr6bnQ32DlfWCwyGmuLPuqTWgEmAm0wlV
	 WiuLDueBTOmSA==
Subject: Re: [PATCH net-next V6 RESEND 6/7] selftests: net: gro: Add PSP
 encapsulation and encryption
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, alazar@nvidia.com,
 bjorn@kernel.org, borisp@nvidia.com, cjubran@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rdma@vger.kernel.org, maciej.fijalkowski@intel.com, mbloch@nvidia.com,
 narcisav.kernel@gmail.com, petrm@nvidia.com, saeedm@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, horms@kernel.org,
 sdf@fomichev.me, sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com,
 witu@nvidia.com
Date: Mon, 14 Dec 2026 21:30:37 +0000
Message-ID: <179728383785.3136.3158749779975792979@kernel.org>
In-Reply-To: <20261210195717.2766996-7-tariqt@nvidia.com>
References: <20261210195717.2766996-7-tariqt@nvidia.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message ('every geometry assertion in this file
  applies unchanged') and the new psp_* block in gro.c's header comment…
- [Medium] For the ip_csum case, psp_encapsulate() puts a deliberate IPv4
  header-checksum error back on the encapsulated frame.

--

selftests: net: gro: Add PSP encapsulation and encryption

This adds a PSP transport mode to the gro selftest. The sender wraps every
frame in PSP and encrypts it in software with OpenSSL, and the receiving
NIC is expected to decrypt and decapsulate it. It also adds the PSP-only
cases psp_spi_diff, psp_ver_diff and psp_mixed, and reduces the MSS by the
PSP encapsulation overhead.

> diff --git a/tools/testing/selftests/net/lib/gro.c b/tools/testing/selftests/net/lib/gro.c
> index 5aaf7a897b0bf..ea720d2772a98 100644
> --- a/tools/testing/selftests/net/lib/gro.c
> +++ b/tools/testing/selftests/net/lib/gro.c
> @@ -56,6 +56,18 @@
>   *  Boring cases used to test coalescing machinery itself and stats
>   *  more than protocol behavior.
>   *
> + * psp_*:
> + *  PSP transport mode encap, enabled with one or more --psp-assoc
> + *  version,spi,key. The sender wraps and encrypts every frame in software;
> + *  the receiving NIC decrypts and decapsulates, so the receiver sees plain
> + *  frames and all cases above apply unchanged. Both sides must be given the

[Severity: Medium]
Is "all cases above apply unchanged" accurate? The commit message makes the
same claim:

  "every geometry assertion in this file applies unchanged."

The last patch in this series, "selftests: drv-net: Add PSP HW-GRO
conformance tests", says otherwise for the IPv6 extension header cases:

  "The IPv6 extension header gro tests are not included because gro
  doesn't support them in PSP mode"

psp_gro.py skips ip_v6ext_same and ip_v6ext_diff for that reason.

One cause appears to be in psp_encapsulate(). When it picks up the ports,
it only skips a fragment header:

	port_off = l4_off;
	if (nexthdr == IPPROTO_FRAGMENT)
		port_off += sizeof(struct ip6_frag);

For the IPPROTO_DSTOPTS packets built by send_ipv6_exthdr() and
add_ipv6_exthdr(), the "ports" are read from the Destination Options
bytes. As a result, packets of one TCP flow get different outer UDP source
ports: 0x0600 for EXT_PAYLOAD_1, 0x1711 for EXT_PAYLOAD_2, and SPORT ^
DPORT for the FIN.

main() rejects the other unsupported combinations:

	if (psp_enabled && (ipip || ip6ip6 || pppoe))
		error(1, 0, "--psp-assoc doesn't support ipip/ip6ip6/PPPoE");

However, --psp-assoc together with --test ip_v6ext_same or ip_v6ext_diff is
still accepted, and it runs with this broken encapsulation instead of
failing with an error.

Should main() also reject those tests, and should the comment and commit
message be narrowed?

There may be a similar problem with ip_frag4. send_fragment4() sets MF on
the second frame:

	iph->frag_off = htons(0x6000); // DF = 1, MF = 1

psp_encapsulate() only rewrites tot_len, protocol and check in the outer
IPv4 header, so the cleartext header keeps MF=1. Suppose the NIC parser
does not match UDP dport 1000 on a frame flagged as a fragment. That frame
is then never decrypted, and the receiver's TCP-only socket filter drops
it. check_recv_pkts() would see one data packet instead of two.

psp_gro.py does run ip_frag4. Since the outcome depends on the hardware
parser, is this known to work on the target NICs?

[ ... ]

> @@ -421,6 +476,228 @@ static void fill_transportlayer(void *buf, int seq_offset, int ack_offset,
>  	tcph->check = tcp_checksum(tcph, payload_len);
>  }
>  

[ ... ]

> +static char *psp_encapsulate(const char *pkt, int *lenp)
> +{

[ ... ]

> +	if (proto == PF_INET) {
> +		struct iphdr *iph = (struct iphdr *)(psp_scratch + ETH_HLEN);
> +		bool bad_csum = checksum_fold(iph, ip_hlen, 0) != 0;
> +
> +		iph->tot_len = htons(ntohs(iph->tot_len) + PSP_ENCAP_LEN);
> +		iph->protocol = IPPROTO_UDP;
> +		iph->check = 0;
> +		iph->check = checksum_fold(iph, ip_hlen, 0);
> +		/* Reapply csum corruption if needed. */
> +		if (bad_csum)
> +			iph->check ^= 1;

[Severity: Medium]
Will the corrupted checksum still be there by the time GRO sees the frame?
The ip_csum case depends on send_changed_ip_checksum() breaking the IPv4
checksum of the middle frame, and that corruption is reapplied here to the
outer header.

The receiver only sees the bad checksum if the decap path leaves the outer
header checksum untouched. The SW decap fallback, psp_dev_rcv(), recomputes
it. mlx5e_psp_offload_handle_rx_skb() calls it when HW did not decap:

net/psp/psp_main.c:psp_dev_rcv() {
    ...
		iph->protocol = psph->nexthdr;
		iph->tot_len = htons(ntohs(iph->tot_len) - encap);
		iph->check = 0;
		iph->check = ip_fast_csum((u8 *)iph, iph->ihl);
    ...
}

HW decap also rewrites the outer IPv4 header. Nothing seems to guarantee
that a deliberately wrong checksum is carried over rather than recomputed.

A NIC could also refuse to decrypt a frame with a bad L3 checksum. That
frame would then arrive as UDP and be filtered out.

If the checksum gets fixed up, all three segments can coalesce. The
receiver then exits with EXIT_OVER_COALESCE, which psp_gro.py treats as a
hard failure. If the frame is not decapsulated, only two packets arrive.

Either way, doesn't the v*_ipv4_ip_csum result under PSP depend on how the
device decaps, rather than on how GRO handles checksums?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210195717.2766996-1-tariqt%40nvidia.com
