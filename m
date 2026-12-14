Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284239;
	b=EiRMbr8ZtQctsL+GcZkriMoyDNwY8qJ4P0ruBiaWZL/VIFS5Xz78N/OPAEs3oPNs4qN6
	 lGosrOlCV1Bv5g1VRYTlxA75t967C9Ccism7Z7CFAp2is8SoAx0CgB/CD83dYpIgY1xwz
	 nirTnBipLkK6bW9q+f603rm61PNeO2vpvpF1Tn7WnSFFVbyjXbMcPO7mWi85PCMPwwZCv
	 doZ8ALYc2DmtBgQ/9jWyvm2L2w9RfWWLxNVmRK0ZmaWtQwznHJashuRxMnEhtJo2i2SMa
	 YfU54wRxssNOsMrsBbRpox+jHBb7Fn7Wj1C/EsETuMHe9fsW6/ds2rfBiOad0PQEe/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Originating-IP:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=RwKo1EMctRMS94FFA5AwaeMEPSabQwgDfCD4tEnyEcs=;
	b=ISMqH7gxp2ZHX6eLafcvGJzG9wdoafXSBo78Z9KkdSHN7WzxNM7GWMkUORNEDe/p05AV
	 RVd12DEG5iCY2R1VoW9TIygXfE54XP0q7dUajgTJ8CQK3er0WZ7oH/BgMrfNz4nZakK2l
	 JE8We3bjLFaDFGWvIRymPdX3GJ5awcc36Q78nvoj1Wc3GsoU1Eni5JzgiMsklPBLLzBGf
	 vkqW8JGmpYEn6juzBqQm0w1PEgjZ+/dhwN17wYtIbYBwe6BpbHCc8JiEn9c2mAc+1PUWi
	 PqjW1lY0ZhvvZAyFgo7g/HozAcLYeVpMWnrAu3BCK0UlQUbUIfnF3u3XlXnolqyml5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Jmb+c7Lo;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902E8606A698
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 21:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902E8606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Jmb+c7Lo
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJI9jl4103704;
	Mon, 14 Dec 2026 13:37:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=RwKo1EMctRMS94FFA5AwaeMEPSabQwgDfCD4t
	EnyEcs=; b=Jmb+c7LoxugpeYfTKrh8AaE9VM8x50iaTazehGgy2/EXxBILp88qT
	FT4X0xJBU/0ffB/F0w13X+wFHWVy4suYB6vzCMWfMHRCe1dLCQPLNxD/qeu2xFlT
	8tB6cbz6k+piUDdCeZKauAFVUQgLdctlENehBdbmvpLfuPPew/hcvtlaEKgDknyk
	Qn7Ce5DoWnRwy/9f540XfrsXfw+W6J0EOZL5DBOZKVEp/eNfqw39wvUu0jvqWdJX
	9pN1LFW67Q7KbmCKQ+g5sLrM7A946hLt+TZ9fWcX7kanPG/yv/SypmmJvVQ5nC2/
	kUUcZMrf5tC7os0Jr8Npa4/z/4/xYJNoQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrw7rycb-11
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 13:37:11 -0800 (PST)
Received: from localhost (2620:10d:c085:208::f) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 14 Dec
 2026 21:37:09 +0000
Date: Mon, 14 Dec 2026 13:37:08 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <sgarzare@redhat.com>, <shuah@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>, <davem@davemloft.net>,
        <edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
        <willemb@google.com>
Subject: Re: [PATCH net-next 2/3] selftests/vsock: use virtme-ng's ssh server
 on virtme-ng >= 1.41
Message-ID: <ayBhhEffNuKzQGMA@devvm29614.prn0.facebook.com>
References: <20261207-vsock-vmtest-vng-v1-2-8eea9c753c97@meta.com>
 <179678289576.3148.12603756712028540705@kernel.org>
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
In-Reply-To: <179678289576.3148.12603756712028540705@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4NSBTYWx0ZWRfX4ZtHHWHAaEC0
 5qqmZOLcRf9po0rMBV1cdEMBe5lw5VaI99zEKxk2GfmHMf3VweuIeO23LObt1mdsLSl41gIMEKe
 RYJ7Dmz6jlRS+D3N/s9Gyoy/B2NoZn3mJXZhuwy/ED2rTAKO/Q6ar54ZP4S2nH1vM/bWyakjeV8
 0tnbZJFf3LzgUELoP3M6yJZKs6fjO4Hz2lhbNNxZDs2JRAXDLMlQuMY4A9lXlzjhDlNwpfqEjde
 YRL1g9VUHfHCWBh1N/lii3XYNF/YcEddxeO40W+JJa6ojdIx3y7sz7LYhlo2vSK+n4cpqEB1qby
 5cZgFErnbJ6S8ytuU1XQ22ZC4iyoa/in0FZEt6PSPN/GWN6Eo3tcRjUVT3j3fOKOhUTZtEwQe1y
 lr0FVz0VA8CcSD8BErfN25hk2mT9ZjYNWKkMtt7e2miRrTcrYsuoYHfmR4zjgTQ/levvmccxenj
 F4sUedGNn4Y4NPJ6fVQ==
X-Authority-Analysis: v=2.4 cv=PqkG/AM3 c=1 sm=1 tr=0 ts=6b206187 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=2glFwgaw5mqKOu2lAeQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: fygZiOXw_nvBAbCI14_JVe5mKi7XONr4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4NSBTYWx0ZWRfX/wBR3QtYyr1u
 tWSnXl4a6ZroZPaMMh4NrugVtff7Z2QMpmg6EE0pXkw2hj1Iapf9TgbnwTxX0glR/wbTrNcwWQ7
 xH3HlQ9oUJpJctPphJnAgeHbH7hd9fk=
X-Proofpoint-ORIG-GUID: fygZiOXw_nvBAbCI14_JVe5mKi7XONr4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01

On Wed, Dec 09, 2026 at 02:21:35AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] vm_start() now runs the real VM launch as `HOME="${vng_home}"
>   ${ns_exec} vng --run ...` (line 528).
> - [Medium] The new use_vng_ssh() gate (`!
> - [Low] The commit message says only that the script now uses "--ssh
>   --ssh-tcp" and a separate slirp network on vng >= 1.41.
> - [Low] The patch fixes a user-visible breakage: with virtme-ng >= 1.41,
>   no sshd starts in the guest and every VM-based vsock selftest times…
> 
> --
> 
> selftests/vsock: use virtme-ng's ssh server on virtme-ng >= 1.41
> 
> With virtme-ng 1.41 or later, vmtest.sh now uses virtme-ng's own
> "--ssh --ssh-tcp" support, because 1.41 changed the private virtme_ssh_*
> cmdline variables the script relied on. On that path the vsock_test
> control port gets its own slirp netdev. Older virtme-ng versions keep the
> existing manual netdev and cmdline setup.
> 
> > diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> > index 46232c883f439..ecc1206608615 100755
> > --- a/tools/testing/selftests/vsock/vmtest.sh
> > +++ b/tools/testing/selftests/vsock/vmtest.sh
> > @@ -29,12 +29,8 @@ readonly WAIT_QEMU=5
> >  readonly PIDFILE_TEMPLATE=/tmp/vsock_vmtest_XXXX.pid
> >  declare -A PIDFILES
> >  
> > -# virtme-ng offers a netdev for ssh when using "--ssh", but we also need a
> > -# control port forwarded for vsock_test.  Because virtme-ng doesn't support
> > -# adding an additional port to forward to the device created from "--ssh" and
> > -# virtme-init mistakenly sets identical IPs to the ssh device and additional
> > -# devices, we instead opt out of using --ssh, add the device manually, and also
> > -# add the kernel cmdline options that virtme-init uses to setup the interface.
> > +# virtme-ng < 1.41 only: "--ssh" cannot coexist with the vsock_test port
> > +# forward (see use_vng_ssh()), so set up the netdev and ssh cmdline by hand.
> >  readonly QEMU_TEST_PORT_FWD="hostfwd=tcp::${TEST_HOST_PORT}-:${TEST_GUEST_PORT}"
> >  readonly QEMU_SSH_PORT_FWD="hostfwd=tcp::${SSH_HOST_PORT}-:${SSH_GUEST_PORT}"
> >  readonly KERNEL_CMDLINE="\
> 
> [Severity: Low]
> This fixes a user-visible selftest breakage. Should it carry a Fixes: tag?
> 
> The manual ssh setup in KERNEL_CMDLINE and the hand-built hostfwd netdev
> both come from the original vmtest.sh. That cmdline setup is:
> 
> 	virtme.ssh virtme_ssh_channel=tcp virtme_ssh_user=$USER \
> 
> The commit that added them is:
> 
> Fixes: a4a65c6fe08b ("selftests/vsock: add initial vmtest.sh for vsock")
> 
> Without a Fixes: or stable tag, stable trees that ship vmtest.sh will not
> pick this up. On hosts with virtme-ng >= 1.41 the selftest there will keep
> timing out.
> 
> A backport would also need the vng_version() helper from earlier in this
> series.
> 
> [ ... ]
> 
> > @@ -350,6 +346,14 @@ vng_version() {
> >  	vng --version | awk '{print $2}'
> >  }
> >  
> > +# Before virtme-ng 1.41, "--ssh" added a netdev that virtme-init gave the same
> > +# IP as the vsock_test netdev.  1.41 attaches the ssh forward to the "--network
> > +# user" netdev instead, and changes the virtme_ssh_* cmdline that the manual
> > +# setup uses.  See https://github.com/arighi/virtme-ng/pull/441.
> > +use_vng_ssh() {
> > +	! version_lt "$(vng_version)" "1.41"
> > +}
> 
> [Severity: Medium]
> Can this check pick the wrong ssh setup when the virtme-ng version string
> has a suffix?
> 
> version_lt() splits only on '.' and compares the fields with -lt inside
> [[ ]]:
> 
> version_lt() {
> 	local -a a=(${1//./ })
> 	local -a b=(${2//./ })
> 	...
> 	elif [[ "${a[1]}" -lt "${b[1]}" ]]; then
> 		return 0
> 	fi
> 
> Inside [[ ]], bash evaluates those operands as arithmetic expressions.
> 
> Take a git build that reports something like 1.40+5.gabcdef. Here a[1] is
> "40+5", which evaluates to 45. use_vng_ssh() then returns true, and the
> "--network user --ssh --ssh-tcp" path is used even on a build that does
> not have virtme-ng PR 441.
> 
> The reverse also happens. A minor field such as "41-3-gabc" evaluates to
> 38, so a 1.41-based build goes down the legacy virtme_ssh_* cmdline path.
> 
> Either way the guest has no reachable sshd, and vm_wait_for_ssh() times
> out.
> 
> The setsid check in vng_dry_run() already uses this parsing, but a wrong
> answer there did no harm. Here it picks the whole netdev and ssh setup.
> The follow-up commit "selftests/vsock: use virtme-ng's ssh client on
> virtme-ng >= 1.41" also routes vm_ssh() and setup_home() through
> use_vng_ssh().
> 
> Would comparing only the leading digits of each field avoid this?

Fair enough, will fix.

pw-bot: cr

> [ ... ]
> 
> > @@ -476,9 +486,27 @@ vm_start() {
> >  		logfile=/dev/stdout
> >  	fi
> >  
> > +	if use_vng_ssh; then
> > +		# Let virtme-ng set up ssh and its 10.0.2.0/24 netdev, and give
> > +		# the vsock_test control port a separate slirp network.
> > +		vng_home="${TEST_HOME}"
> > +		vng_opts=(--network user --ssh "${SSH_HOST_PORT}" --ssh-tcp
> > +			  --rwdir="${TEST_HOME}")
> > +
> > +		netdev="user,id=test,net=${test_net}"
> > +		netdev+=",host=${test_net_host},dhcpstart=${test_net_guest}"
> > +		netdev+=",hostfwd=tcp:127.0.0.1:${TEST_HOST_PORT}"
> > +		netdev+="-${test_net_guest}:${TEST_GUEST_PORT}"
> 
> [Severity: Low]
> This isn't a bug, but the commit message only describes switching to
> "--ssh --ssh-tcp" and giving the control port its own slirp network.
> Three other behaviour changes in this block are not mentioned in the
> commit message or in a comment:
> 
>   - vng now runs with HOME set to TEST_HOME. This changes which vng
>     config, caches and Python user site vng uses.
>   - --rwdir="${TEST_HOME}" is added.
>   - The vsock_test control port forward now listens only on 127.0.0.1.
>     QEMU_TEST_PORT_FWD (hostfwd=tcp::${TEST_HOST_PORT}-:...) listened
>     on all addresses.
> 
> The HOME override looks like it is there so that virtme-init installs
> TEST_HOME/.ssh/id_*.pub into the guest. The follow-up "use virtme-ng's ssh
> client" commit suggests this, but this patch does not say so.
> 
> In-tree callers connect to 127.0.0.1, so the loopback-only forward does
> not break anything today.
> 
> Could the commit message or a comment explain why these changes are
> needed?
> 
> > +	else
> > +		vng_home="${HOME}"
> > +		vng_opts=(--append "${KERNEL_CMDLINE}")
> > +		netdev="user,id=test,${QEMU_TEST_PORT_FWD}"
> > +		netdev+=",${QEMU_SSH_PORT_FWD}"
> > +	fi
> 
> [ ... ]
> 
> > @@ -497,7 +525,7 @@ vm_start() {
> >  		ns_exec="ip netns exec ${ns}"
> >  	fi
> >  
> > -	${ns_exec} vng \
> > +	HOME="${vng_home}" ${ns_exec} vng \
> >  		--run \
> 
> [Severity: Medium]
> The real vng launch now runs under a different HOME than the checks just
> before it. Can that make the VM start fail on some hosts?
> 
> On virtme-ng >= 1.41, vng_home is the new mktemp TEST_HOME, which holds
> only .ssh and vsock_test. Two sets of checks still run with the caller's
> HOME:
> 
>   - vng_version(), called from check_vng() and use_vng_ssh()
>   - the kernel detection in vng_dry_run():
> 
> vng_dry_run() {
> 	...
> 	if version_lt "$(vng_version)" "1.41"; then
> 		setsid -w vng --run "$@" --dry-run &>/dev/null
> 	else
> 		vng --run "$@" --dry-run &>/dev/null
> 	fi
> }
> 
> Python works out the per-user site-packages directory
> (~/.local/lib/pythonX.Y/site-packages) from HOME, and vng reads
> ~/.config/virtme-ng from HOME.
> 
> Suppose virtme-ng was installed with pip install --user. vng is still
> found through PATH, so the version check and the dry run pass. The real
> vng --run, with HOME=/tmp/vmtest_home_XXXX, cannot import its package and
> exits at once.
> 
> The output goes to /dev/null unless VERBOSE is set. The user would see a
> missing pidfile or a guest ssh timeout, which is the same symptom this
> patch is fixing.
> 
> The same split applies to defaults in ~/.config/virtme-ng/virtme-ng.conf:
> the dry run applies them and the real run does not.
> 
> The follow-up commit "selftests/vsock: use virtme-ng's ssh client on
> virtme-ng >= 1.41" uses the same HOME="${TEST_HOME}" pattern in vm_ssh(),
> so the mismatch is still there at the end of the series.
> 
> There is also a smaller change on the legacy (< 1.41) path, which now
> passes HOME="${HOME}" explicitly. If HOME is unset in the caller's
> environment, does vng now get HOME=""? Python's expanduser() would then
> turn ~ into "" instead of looking up the passwd entry.


Will fix.

Best,
Bobby
