Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797568927;
	b=TqnFuUMFDc2X5ANMnxWgk/YOJtj4skB2dEaK9JItmrFDTmlxM2LPK+SRQo0iYBC5X85f
	 6Y0IfnQwMf88woxxs0iXIWmnEGFRlt41fa4fkJVXni3Itzf0OUhSmyAFeiD28K4Ye4C/6
	 /rmyX5toai7wQspxnA6LenMf7AoSGhLWgIXEoSmppzcOM8b4yaTGS5XFplDsqnVax0UmE
	 /QoPO+PHjTNahsJMkQtH6bIW5FT5igaiAGNj/ppaO3TF0tTtPHt/uC6SnhVmeqHWT5JTM
	 y2ieedy2ZwCfim/MZXclhUwwwwUtollMImIhFpsBHRzzfZhKhTvvqUwF6sbqIlL0Q7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
	b=4ignZeG5dNlSz9SUaimtBR1VDuYg0hyoCbDgm9v/fjKKsdNBCYfamtJLon8FCGLSQczP
	 T1FD+xnnMA5n5Rx8HUG1fEvX5p9XfZNIJZNLxbL69ZpfbxH4VfUdQCz/2zFV8kvY3mSXL
	 pNmLRMRHppP2Ffrx1kwHYYK9kFE6XGdyR/rfgio3OREXGVNqb6dt8+vvIn8xuoWubEj+G
	 Oiedvk2fzG7onaIi4cZWdZbrvjJe3QL0N6mtvjOl2vPVtbNpQTbi7M+QTsmRw4samEo2r
	 CgQto3ipYU0xCkJTd/vfWyw0CM8jRdxw5S10zF2es/UlVDzvY6694/wq3wbPZPEFKYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WDdswVs/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A761B606A31D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 04:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A761B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WDdswVs/
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1ae7fc5681dso3462c88.1
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 20:42:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797568926; cv=none;
        d=google.com; s=arc-20260327;
        b=eGnzVmiydyiN33ZTrvmoeZLZwpx6xZZvlvZifWiq9UuLb3/k5azEnsaYrOVU8U/piQ
         QMiqlB/5DW1DGmiO9rVIJNBGSUsobnnZRf5yMV2Kojn/Z67FooXcke8yiR7Prc+RH0f8
         DLfUA3a+jgxQShNT6bEAIyTYX02QNsY6Xbj6IhRG6sG690etWU+FgAPWRUOyOSzKlSR4
         jfZzlBEQxjptES2Z95mCV9RUnjIQTXd4NlYXTcVKNud5ybL54ThuynbB+R6BBCPnXWeL
         W/EvaKWxrr4YTARu3kwiO5IZlnYPAfKcIcCtOBCpQmJyQEH7QUY19CXQcvNaPyjGjeZa
         LKRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
        fh=yELvJA7mylfiMC6Cy9C6wjb+IogzwNRFCqgHniUZQz8=;
        b=Wz0/NSe+KofnDOza9O1CJjgHXiaV/SNo9/7NzG0hXGk6IKmsiKp8BzNUzoz0WY0+lq
         38c0EhOXgmRQybXuyrI+SMS0VDzCJ9Gc+GsRVEwr4bxZPblLPBqbByVoR9mMjSh5OQ5b
         Suojw6AOSiTlL6fOV3La7u0+dpwvKQ4dLfbznPVVMA2o679cCbhqRq0Fug8wE949kYS5
         zScHMIkZItLFXxeH9TFK10/YYB4yp2CwQv2FXSGQbrBmvcwTM08e02xOGM4JlAcMJkEQ
         9I2485bFA42s+lQRBmhJpRlocwD4nWaMKNRLxUv6MMXyaNaKOeamyXNu4h3TTHvnWx/P
         c+0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797568926; x=1798173726; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
        b=WDdswVs/NZF/lyEJo0bsWgyFCGTtLdjDjKxwI47EF09wsEwQVFYDhI7pcQL1wJbMwV
         EGjpp8T6jMKuTnnk4qOpLPm6le8oxmDc+njSQj/zrrOr44HBraGxYG50jOq/h5QbZ7Hg
         l/JT6/mAQH78M+XKKri/nCDldesE+S6mT01OZYBrGNPPfiz0nmfotE+a+9ihcay/rO3T
         ktAvL8bWmdnNqDO//831ixAAtHoHRwSOnjE5k+M7ebOSWAMEW8Oqa6QoHt5D+Rllubki
         DnsuKd8srzZNonlMgLlnFzxAcDB1cG4Mc2Jq5FLbXj7ch7TwTeY9EIaHFbYONPjy+s6N
         VNTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568926; x=1798173726;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
        b=A84g7gPisnF26UgRjKraiBF85jw/GBlrzKL6/SsH25+cspAQ3rczw60myzvnoY9bVU
         ozA/n6XdFx3YDSE+9Zt5bL2L1w81ZTDs7neVOU/qP+EoFqZR9RcGjF5qUz6H0bBxfxjG
         RfWUXdkSN+rdpSK4eAtjpmSL/5gNwfV6uAwbY+c5lLJpWu71stvzam5tsEPSbhI9jrUT
         +/+F+0U70GOsMYB5T2eel6aGjWA2Xo5ZAou3jLNkuY/wMe2d9XdvmiwV1nJQywRZ5c7h
         MZPHi46g8jrAx1F+O+cr8hTvYr+pplvGKLiLGSu8TFnAX5DS5gOhLa2yVqF3imYTyzfJ
         s6WA==
X-Forwarded-Encrypted: i=1; AL+hErG9cFQHNDXwmYMxZ29VyJRy0ZT+Tfkxic1dw260Dw6u9tLAQ536oPIkRpSi138FFW9W9/DbQyJ9c8drG3uWIA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHAWyilMp0GrpHgQtybyhXjoq1/BYv35h0K5GIp5Dq693cr/HH
	w3QuLo7+oowbEYDCOAMcFuSdgBhv2+1+OAzz1WkdOGjrISuUSyGz1QW3f/so+KFTIDyBxl0kUhn
	Qr8XJNgpvBp4MwqeT+ui+BsXsCFlh9C+JBFCMb3JN
X-Gm-Gg: AZFdTZd1WbbZp7n/IVeD/agAy0FSHCxQ/gfna1mg8CrYv1/srQRJ000vIBccYMRnk7S
	lJ4mbX3ZqMIbMijnsKvqtIHcMpv057txDFpuXlpAsXfaCoM+4pK8z6wEflu2QU/je6kZYdkEaVm
	wEBPGTFPK2ZK/vkC57yU69384msfKBmLhRy6gjxhbpnpkSqf5Rmly8enV4ZgRB3gn/EfjGjJjlx
	mxnpapQjp8gWIKJBDqPH6zPYeSfKUCtV7sFvi+RAkXa7A+RQ9/0fkzE1YAEiLCawSJ35QmgdWoe
	ghFoU+DAkfoWx7OYmfrkQv9BpygarDI0irMBROM+/ETBoi3rA2TJjh0/niklWmooeBLLu8ihlLY
	Vn5C5SiTl+ocfkJXV/kb3pfUFBPC24UibuNOfTWaQ5sZAJQlDArsPILAuMCcUV0Fv4G+fqAwqM7
	HVKDNobMd8U2gdX3hYZo+u2Q0/8RzVLQq2l8zCbU4XYuYxiX2s1ZU4hi+Cbrh+wGHNkdk7Bdied
	DbHRRzBFVy8TdLwMCDzfaNvblmmWw==
X-Received: by 2002:a05:7022:420:b0:12c:be9:7ce with SMTP id
 a92af1059eb24-1bddbdf84f5mr466046c88.2.1797568924624; Thu, 17 Dec 2026
 20:42:04 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209164510.4145983-1-keiichiw@google.com> <SJ0PR12MB6806F874413EDD3F720FB634DC5D2@SJ0PR12MB6806.namprd12.prod.outlook.com>
In-Reply-To: <SJ0PR12MB6806F874413EDD3F720FB634DC5D2@SJ0PR12MB6806.namprd12.prod.outlook.com>
From: Keiichi Watanabe <keiichiw@google.com>
Date: Fri, 18 Dec 2026 13:41:50 +0900
X-Gm-Features: Aa3M54ppW_02COk7UlsUEoZo1JJbY30RxMy8LiWuh7Jh7VgFHidM9RKXvxYw-7Y
Message-ID: <CANb2CJEZkj5z-hVA3UPyyCY8SiYpWssS5R7=9MSUpn_ednUF5A@mail.gmail.com>
Subject: Re: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
To: Parav Pandit <parav@nvidia.com>
Cc: "virtio-dev@lists.linux.dev" <virtio-dev@lists.linux.dev>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, 
	"qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, Joe Hattori <hattorij@google.com>, 
	Jonathan Protzenko <protz@google.com>, Andrew Walbran <qwandor@google.com>, Dmitry Torokhov <dtor@google.com>, 
	Will Deacon <will@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Jason Wang <jasowang@redhat.com>, 
	Anatol Belski <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, 
	Daniel Verkamp <drv@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Parav,

On Thu, Dec 17, 2026 at 6:42=E2=80=AFPM Parav Pandit <parav@nvidia.com> wro=
te:
>
> Hi Keiichi,
>
> > From: Keiichi Watanabe <keiichiw@google.com>
> > Sent: 09 December 2026 10:15 PM
> >
> > Hi everyone,
> >
> > We are announcing lean-virtio [1], an open-source, executable Lean 4
> > specification of OASIS VIRTIO 1.4 CS01. It currently covers
> > Split/Packed virtqueues, Modern PCI/MMIO transports, and
> > Console/Entropy devices, and we plan to expand coverage going forward.
> > We also publish a side-by-side HTML viewer [2] mapping the OASIS text
> > to Lean (no Lean installation required):
> >
> > Repo:   https://github.com/google/lean-virtio
> > Viewer: https://google.github.io/lean-virtio/
> >
> > We see three main benefits to this approach:
> >
> > 1. Improving spec clarity and correctness through formalization
> >    Formalizing the OASIS text in Lean surfaced 26 ambiguities,
> >    omissions, and spec bugs [3] -- for example, a missing read barrier
> >    in the Split used-ring consumer pseudocode (=C2=A72.7.8.3 / =C2=A72.=
7.14). We
> >    are happy to discuss them here and also plan to upstream
> >    clarification proposals to virtio-comment@. Proving theorems and
> >    witnesses over the formalization further shows that, at the spec
> >    level, the rules are mutually consistent once those issues are
> >    resolved.
> >
> > 2. Formal verification of implementations (WIP)
> >    Using Aeneas [4] to translate Rust to Lean 4, we are verifying both
> >    a guest driver (virtio-drivers [5]) and a VMM (crosvm [6]). Beyond
> >    spec conformance, we aim to prove safety under adversarial peers:
> >    e.g., that a VMM stays safe against a malicious guest (such as
> >    panic-freedom and termination, depending on the VMM and verifier),
> >    as well as driver safety under an untrusted host.
> >
> > 3. Using the spec as an executable oracle
> >    Because the Lean spec is executable, it compiles into a standalone
> >    oracle for differential testing. The repo includes a lightweight C99
> >    trace recorder and offline auditor (with a QEMU walkthrough [7], and
> >    no Lean linkage in the VMM/device under test). While existing
> >    fuzzing mostly targets crashes, this also catches subtler spec
> >    violations. It complements frameworks like virtio-villain [8];
> >    running its in-scope tests against lean-virtio helped cross-validate
> >    both the spec and a few edge-case test assumptions.
> >
> >
> > We have also run preliminary tests against several open-source VMMs and
> > guest drivers. We have started reporting the issues we found and will
> > continue reporting the rest to each project as we go.
> >
> > Feedback is very welcome!
> >
> Indeed, an interesting project for us too.
> The main part missing is device type specification validation, such as fo=
r virtio net, blk, console.
> Any plans to extend the project for those extensions?
> Would it be of your interest to accept contributions of such extension?

Thanks for the interest!

Yes to both.

In the current version, we have already formalized the console and
entropy (rng) devices as starting points. Both specifications are built
on a shared device framework (LeanVirtio/Spec/Device/Framework.lean),
which is designed to be reusable for other device types. Going forward,
we definitely plan to add broader device-type coverage, including widely
used devices such as virtio-blk and virtio-net.

We would also very much welcome external contributions, whether for new
device specifications, device-level conformance checks, or improvements
to the existing layers and tooling. Contribution guidelines and
verification checks are documented in CONTRIBUTING.md on GitHub, and we
are happy to collaborate on the design or review PRs.

Longer term, if this proves useful to the community and the VIRTIO TC,
we would love to explore making it a shared resource officially adopted
alongside the OASIS VIRTIO specification (e.g., as a companion formal
spec or validation reference). As a precedent, WebAssembly officially
adopted SpecTec [1] to maintain a machine-checked formal specification
alongside its prose specification. Likewise, having a machine-checkable
specification for VIRTIO would be valuable for ensuring new device types
and extensions are well-defined, catching ambiguities early, and
validating implementations.

If you have specific device types or spec extensions in mind that you
would be interested in prioritizing or contributing to, we'd love to
hear about them.

Best regards,
Keiichi

[1] https://webassembly.org/news/2025-03-27-spectec/


>
>
> > Best regards,
> > Keiichi Watanabe and Joe Hattori
> >
> > [1] https://github.com/google/lean-virtio
> > [2] https://google.github.io/lean-virtio/
> > [3] https://google.github.io/lean-virtio/?view=3Dambs
> > [4] https://github.com/AeneasVerif/aeneas
> > [5] https://github.com/rcore-os/virtio-drivers
> > [6] https://github.com/google/crosvm
> > [7] https://github.com/google/lean-virtio/blob/main/conformance/auditor=
/QEMU_GUIDE.md
> > [8] https://github.com/weltling/virtio-villain
>
