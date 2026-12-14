Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275631;
	b=RNMgSdleBAxgkDFmLiYG2eUHWpPnSwO+hDocZJvXw2nvq8zEGsZzL3a10kJgA+7nihWs
	 ojApPYIMJvtEZL4+6Xe+4H3T4roMd1h4RAvt8NUL2W3i0vxYJc98aG2X8Er6HjDbwNp65
	 cSOy7GoJ/y6aL9feHaYCsxTb74vcFAqp2Ny2cWGChaYZniunMBGIPrWsv5bR5ttGyFeXb
	 fLLHZ7BtlYPcV9tVHb5HJpy/71srM71tQS1ydZE4Z/2ak0gKC22veW6xy70C40GUVLZ+F
	 qU+VHYuU3xHGH5YmCTaPLAG7JgAFT1d+px9r1vTIjRWK3vkjd1tlFKJmU5qgrvV2p6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Originating-IP:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=RuU/aqDQ+yDc0lOyCPLsiqdFpNDsph7ctq/fKOdwY64=;
	b=CMW1slicj6gkguQDkNENrep5vEOkrCW0SFopTDKIc7EgHMtVB5IpCK/Dbrn5gnEDbSMG
	 ihVkN46mBZoriFC4roBmd4w8AIVDP8yWPmz7rQpZP5CIaZoxmZ8dTMm3+gqx85xt+IbOL
	 FhDOxEFjRV3132ZklGGd8OkL2+3S1PGys0Ewf7w6zoUb1QQd7EW2RSPvmQbJeKcGbDE2Q
	 QaTE1a5OOo/NYJO1svLgCPojbFkN66WrrL7puDjjoD+mtLLFMQDPKfsewvHoGAPR4bqOi
	 jqcpwEPnuoezHaNQbDzM9CW2G+JCBQafqAb88Qui8x+E3J5MP4WPUYk6VSBWaOc/2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=htGGmQAD;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0FC606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 19:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A0FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=htGGmQAD
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9kSu227579;
	Mon, 14 Dec 2026 11:13:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=RuU/aqDQ+yDc0lOyCPLsiqdFpNDsph7ctq/fK
	OdwY64=; b=htGGmQADSL7R8iI9txu+dWpEaDAPT//T5mi7fTqgxufD/OGQkaiL5
	DzwJopYMkn2ffD1Gy7SygOa40FpZF/wOOFvx3XxmzYNlOaida2ArIDpCjlILPPCq
	4x9oLCwdJldYoDkOEBZv4F7g/HcPQL7N8O7ZmcCO/u7kCPBgd2FyMCTLPMLbKSCz
	SYq8Yvs6NXrmq+86qajBomQQocLMHeYJytAmhcw0KneYuQayYuy613wxV7gxNNhI
	WWOVH7xK5Ilhok7B8icfYxRXKPHvmVw7FlahVh5t7sBVFr5H6RjJ2HqydMqQ+Jix
	tzB/wHRQ2dEjETN6GrLxN508rTakpPA2g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh362kdsg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 11:13:46 -0800 (PST)
Received: from localhost (2620:10d:c0a8:fe::f072) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 14 Dec
 2026 19:13:45 +0000
Date: Mon, 14 Dec 2026 11:13:44 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <sgarzare@redhat.com>, <shuah@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>, <davem@davemloft.net>,
        <edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
        <willemb@google.com>
Subject: Re: [PATCH net-next 3/3] selftests/vsock: use virtme-ng's ssh client
 on virtme-ng >= 1.41
Message-ID: <ayA/6E+EXHFQBuUs@devvm29614.prn0.facebook.com>
References: <20261207-vsock-vmtest-vng-v1-3-8eea9c753c97@meta.com>
 <179678289713.3148.8162912748310534509@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179678289713.3148.8162912748310534509@kernel.org>
X-Proofpoint-ORIG-GUID: edEEntF2kKjUwTyuplqkrXQCamlsSLOS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3NiBTYWx0ZWRfX/6TUw/hFiuuW
 wTihwVp9lj6EyaCzddGhdgdz8nU7P/mGeifaX5LwUPI15oUxj7QPd/yGe+eP6XEJLAid+WQEPoc
 IQuwnEyFD79qkbWNEOwoCnDnsSx9Gpg=
X-Authority-Analysis: v=2.4 cv=M9zYuCws c=1 sm=1 tr=0 ts=6b203fea cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22 a=9R54UkLUAAAA:8
 a=VabnemYjAAAA:8 a=VwQbUJbxAAAA:8 a=YSzQP-fR5ffnt6aODAUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=YTcpBFlVQWkNscrzJ_Dz:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: edEEntF2kKjUwTyuplqkrXQCamlsSLOS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3NiBTYWx0ZWRfX87Ru2kQMlp5V
 L/afQynHNglr94ZJ73ykB5dNSrgZVK8/QYr57hC3U3+rDnU4w0l8ixpm/G1fqTZfmc1FIg9CHo3
 EwE2y9i1Nldj8TxVWxaOHNmSJE89z2py1k+F659xpjNSZcIUc771qTxRbR7PHr9+QCZuA9OgYzx
 +apFUHJe6Fu9pr8nVMLDl7mVMx0iFPQus45BXukXM6hrft74d2LammAfHuIqcL5w/rEPKF90mmV
 /ZlxJqbZcgj0a/IJ9z7R/20W4EwCetOAwcQuAjaF0dYjk1GUKKxwT3hi0ZkakuDc0RZEwTRIQ4z
 BIsA7hipG1TLZDKxjQGX1c9xEzvwUfeApB90IwAP+yWjxrnXO8wQPMzwXsjsdNl16eF0yWMYZc6
 rpBo2AoaDczO6OAePw4f1YXjQXD5XbSS2STRnkRcFrTj+zVMVgZ/DXeAmFYbfC6ktnDmJqLujro
 gsTtv/HFpgzfxWtgg1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Wed, Dec 09, 2026 at 02:21:37AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] On virtme-ng >= 1.41 (when use_vng_ssh() is true),
>   vm_wait_for_listener() in tools/testing/selftests/vsock/vmtest.sh used…
> 
> --
> 
> selftests/vsock: use virtme-ng's ssh client on virtme-ng >= 1.41
> 
> On virtme-ng >= 1.41, this patch makes vm_ssh() in vmtest.sh use
> "vng --ssh-client" in place of its own ssh invocation and generated key.
> vng --remote-cmd does not read stdin, so vm_wait_for_listener() now passes
> its script as a command-line argument instead of a heredoc.
> 
> > diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> > index ecc1206608615..e92a5a81539ae 100755
> > --- a/tools/testing/selftests/vsock/vmtest.sh
> > +++ b/tools/testing/selftests/vsock/vmtest.sh
> > @@ -255,6 +255,22 @@ vm_ssh() {
> >  
> >  	shift
> >  
> > +	if use_vng_ssh; then
> > +		# ssh(1) consumes "--", but --remote-cmd would pass it to the
> > +		# shell, so drop it.  --cwd overrides the implied --pwd.
> > +		if [[ "${1}" == "--" ]]; then
> > +			shift
> > +		fi
> > +
> > +		HOME="${TEST_HOME}" ${ns_exec} vng \
> > +			--ssh-client "${SSH_HOST_PORT}" \
> > +			--ssh-tcp \
> > +			--cwd /root \
> > +			--remote-cmd "$*"
> > +
> > +		return $?
> > +	fi
> > +
> 
> [ ... ]
> 
> > @@ -601,10 +620,8 @@ vm_wait_for_listener() {
> >  	local port=$2
> >  	local protocol=$3
> >  
> > -	vm_ssh "${ns}" <<EOF
> > -$(declare -f wait_for_listener)
> > -wait_for_listener ${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}
> > -EOF
> > +	vm_ssh "${ns}" -- "$(declare -f wait_for_listener)
> > +wait_for_listener ${port} ${WAIT_PERIOD} ${WAIT_PERIOD_MAX} ${protocol}"
> 
> [Severity: Medium]
> How many rounds of shell parsing does this string get in the guest when
> it goes through vng --remote-cmd?
> 
> The string now holds the full body of wait_for_listener(), and none of its
> $ references are protected from further expansion:
> 
> 	local port=$1
> 	local interval=$2
> 	local max_intervals=$3
> 	local protocol=$4
> 	...
> 	for i in $(seq "${max_intervals}"); do
> 
> With ssh(1) and a heredoc, the guest shell parsed the script exactly once.
> As far as I recall, virtme-ng's ssh-client code wraps remote_cmd as
> bash -c "<cmd>", escapes only the double quote characters, and hands that
> to ssh. I can't confirm this from the kernel tree, so it depends on
> virtme-ng internals.
> 
> If vng does wrap it that way, the guest login shell would expand every $
> inside the double quotes before the inner bash runs. The inner bash would
> then see:
> 
> 	for i in ; do
> 	...
> 	done
> 
> That loop never iterates, so wait_for_listener() returns at once and
> vm_wait_for_listener() stops waiting.
> 
> Callers such as vm_vsock_test() in server mode would then start the
> host-side client without waiting for the guest listener. Tests that should
> pass could fail now and then, and some negative or namespace tests could
> pass for the wrong reason.
> 
> Could the quoting behaviour of --remote-cmd be confirmed, or could the
> script be passed in a form that survives an extra expansion? Neither the
> commit message nor the new comment in vm_ssh() describes how vng quotes
> the command.

This doesn't happen. For --remote-cmd, ssh_client() in
virtme/commands/run.py builds the guest command with shlex.quote(), so
ssh gets it as a single-quoted argument. The guest login shell strips
that one level of quoting and hands the string to /bin/sh -c untouched,
so the $ references are expanded once, by the inner sh, same as with the
heredoc.

>
> >  }
> >  
> >  host_wait_for_listener() {
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-vsock-vmtest-vng-v1-0-8eea9c753c97%40meta.com
