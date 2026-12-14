Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275766;
	b=E6npAB6sXuqVv36JBeYiTYBCaSE1vk0imzXuab3SRA4VndWkn1RB2QYL+B22JBGjHg6P
	 3rP1LVPhFfFyuqXipsorOsqyGzT9lc2poY7e6z+LC/XbMrfA6T2tzrxjFbe1pKTKzuAdm
	 Ndm1/byzN4y69q7awfbiA/UA/XU6KWsrbFtK95M6KRJrBXRgnyxUG3XU+L17oGCGcm9MB
	 n58V0uSlHaoHC+x+zKed0mmEEQYuO2U/ahLuMDoALGeGLxGfduh2US+aDl9glz6FgTpA4
	 3LqbUljbT1GmrFdAsSdDBI2X5P2utOZCXmesfzV4jwETDAYIRVqdRBHFcZxquKj798w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=uBwYAi8iioPVWxT4Rwr/FJFv+zgltJdbRp3e5x2wFVY=;
	b=fhAX7p55OD76F5gsBzsOOUuxHJXY74FhU8+TW8WiAe9kVK5BrCKkq8yB8wmn0NgzPYiO
	 mcs+d8/5O7PeKe88YXPSHomPHZ3SPPW/TyQy1afmvo2+vDSEZkhyFheEOlmARxGG5NrGr
	 7Ft/lknE3BpwGbqJR6MOHNzQgCW4aUya+hCb7aG5B1/DaCr2L0WQidZUjOQz1G/ufdpir
	 yIeTmnkfpSoor4MUnn0U1oMVpCAIKyGx5s93zH8+ydMZsPsafTPWm3/AU4rpJxmRgqMoK
	 CN1/CTNb32LocYNeH/QU0NtqE8FxeW4dNtQx2nY8RJctNERiQ32Gs0vzMkEbtkkgU7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MxFz8Z2C;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B5E606A31D;
	Mon, 14 Dec 2026 19:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MxFz8Z2C
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAx7j4154956;
	Mon, 14 Dec 2026 11:16:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=uBwYAi8iioP
	VWxT4Rwr/FJFv+zgltJdbRp3e5x2wFVY=; b=MxFz8Z2C12F9saD/UenEQ0m7Lnv
	8vh+tEklgjhK1yV4ElQusVZrj94NEgrgmxC9+xqmzthIvn9/7o4NSXCf0MFy5hqc
	wXgsRKkThkTOookDMqFvgc+TDGY6LvgWlnmNqM3cnZeEh+PZW0KmxF8UO67darmU
	A7U6rUHnlItpk4F/9U9zld0STS9qBki2/n243RRqJLJg7cGTxfAEBOEJpllMNCPo
	B2h6Vfpg0Ei96NkKS67PwGHLv7/2JQb419OOn7Ts53hI3MRS7paEja1Ei0tyDMyp
	iaUeKo+2uZ3/VvKZi63hlQKrTTVLB6Z4ah7vs3yMew6N1TU3vGqVRGJM2nw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4vgu94b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 11:16:04 -0800 (PST)
Received: from localhost (2620:10d:c085:208::7cb7) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 14 Dec
 2026 19:16:03 +0000
Date: Mon, 14 Dec 2026 11:15:58 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <virtualization@lists.linux.dev>, "Michael S. Tsirkin" <mst@redhat.com>,
        Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net-next 3/3] selftests/vsock: use virtme-ng's ssh client
 on virtme-ng >= 1.41
Message-ID: <ayBAbj8bsezauhoc@devvm29614.prn0.facebook.com>
References: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
 <20261207-vsock-vmtest-vng-v1-3-8eea9c753c97@meta.com>
 <sashiko-outbox-257785@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-257785@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3NiBTYWx0ZWRfX9BHmGLdjSvbP
 2Rf6//xIXFObw68BGwNW8bU5l8NVrFBhIHoqZxpMHpi1JCWdyzSsqWCtRGwDOPKrjogxNuAlNGb
 QjLhtLKqFj2wZBTx86Y065bHH69RTfM=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b204074 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=2OKapmuFcw1fbSUyoOgA:9 a=CjuIK1q_8ugA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3NiBTYWx0ZWRfXxRjB7aK6iNow
 AQvagiW726Lx9q9LxaCDe+fGx32cNqi80xXYVXyynwruWbakMM+zV0UTEYILFFgu9Y8UuIWrpkl
 4X6V6W0/93WzT6T0N262lULdkbp7MzRmbf4EIEe++Zm9kAtt5nXW+zUIO31IPwlmSF7Cbw9WplJ
 r/1UKOvKbd+dVjc8QO8a20eSwwMq+YW+J0gRwBY2//pFPtbLpx4Injq+r2I9udgSOGJNYVBLTip
 5Hng0su/0vjL+kCeag2r7djx6fGslr4/PYwXsiY2dNPa/AlglB14DNFfhUjwHFSdQt5YyEn65OR
 Xr5Q8O70LoTTGfCm1CpqpWMntBk0xBakm10gDVgzL2YcXU4GCKOdY+hA2ux/56Zw615tNNNACAL
 lPpWi6Mcb+fCEIgHERZfu+3JfP9ocb9vXQsYuEHxpwsh68KuUTNDZLdi42IBoMcznr1URZ2B5wD
 MCD2+yvlE2NpNHuJbKQ==
X-Proofpoint-GUID: tnVg4d93k68fa73pN_S9i6pCzLH-TES3
X-Proofpoint-ORIG-GUID: tnVg4d93k68fa73pN_S9i6pCzLH-TES3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Wed, Dec 09, 2026 at 01:19:43AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/vsock: vm_ssh() omits --user root for vng
>   --ssh-client
> --
> 
> commit 6ae1ec5ea042a72246ceac3a727c2c92d7e8c9d8
> Author: Bobby Eshleman <bobbyeshleman@meta.com>
> 
> selftests/vsock: use virtme-ng's ssh client on virtme-ng >= 1.41
> 
> This commit switches vm_ssh() to use "vng --ssh-client" on virtme-ng >= 1.41,
> skips generating a separate SSH key in setup_home(), and updates
> vm_wait_for_listener() to pass its script as an argument instead of on stdin.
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
> 
> [Severity: Medium]
> Should this vng --ssh-client invocation also pass --user root?
> 
> vm_start() launches vng --run with --user root, configuring the guest SSH
> server for root, while vng --ssh-client defaults to the invoking host user.
> When a non-root user runs vmtest.sh on virtme-ng >= 1.41 (such as
> vm_loopback), SSH authentication in vm_wait_for_ssh() fails and times out.

Not correct. In --ssh-client mode vng doesn't pass a user to ssh unless
--user is given, and takes it from the ssh config that the --ssh server
side wrote instead. vm_start() passes --user root, so that config has
"User root".

Both sides run with HOME=${TEST_HOME}, so the client reads the same
$HOME/.cache/virtme-ng/.ssh/virtme-ng-ssh.conf that vm_start()'s vng wrote.

Best,
Bobby
