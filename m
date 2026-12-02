Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796245471;
	b=yzwqgsrwJvrxQB+y/ibDnKlAcZ4CC4y7Dsh4nRMq/CFseels8nLChILUWQ4oxD/yk5FS
	 Q6Rj/jAUwOuq7Vm3uwOQ3ULe3i0CGqlVLXRhwACq8jzNH39LfcY3KJasZCg2eLtCIvUKA
	 +I3GwNX+DDIvQ3ikHqjn915o4coH7LF3OJLcZEmE6/6rIQM0steRsdK+bTmi5y7KX8r7e
	 aYzLAz2+98+48yR1bo0MedIBpD20G4Ee2yTX/3nhshYTF1O5QRKPJop3JXK4XIQeHIh+m
	 sOfzekaM0DmoUAhjAfjmiG4pQYkQ6QWMQTIcVL8ub7OV+aikaaOFa68dpHj5FRTiCXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
	b=J/pzlYTgUCvuESLd4DfYu6nyEr/aFmAloOxf+prq/yoiA/qMDdtqT/P8AjzhErficoLS
	 t6Uklx8CaDrv7RZ02i9v9nRK7WI5+WTAxqLrnRdSgzMwy5lYF/W1v7iXjGd+E9M+qe3on
	 GIu/kkl4+17GCQ1CSK5IGNGYthMvHsqVFzGhvLxBSaRYdBzxxP6s3gvoef66E1XjI5Xli
	 jktlsl+fmY6XCNOFTyYaXh3JBrybZhuMFxFy6spgm04mn+nOKBb7xd8g0nTXrBMY8Mu0F
	 76i/FAw61PEevRkdM/SXdH+YrjD4UazYcN3ryJ7QOlUUonrS5zYjKP1xpsDeqQ0ITOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Sx4zCI2c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC1A606A6A4
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC1A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Sx4zCI2c
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so5465682b3a.3
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=pDc2bfzWD4qsr7q4wvv0cma6eQTjhp6XVG8aqXUdfDcILEQ1yG0mKi6ySREQmOQhtI
         LgRN1pFMpxi/gzsG99w2myroarKHTUbylBpPTa0x/BWwwKHpv58RC+bMEeIFsZgx+Mq3
         3HapVJH3TgNv/VWzORG6D3SeZXeA7UHfTyRHM6oIoijIG2QXMuGYF7ijLuQvGCjM9jxq
         4HjkDDhcHIAPFrUEzFbDlKsTzdLGmu7Idz7rseiZc3jT09XdZapbEH9lLMdxwcyHhgtG
         v4Dq4/qGik59lJjAC6ActMfJlFjjfa2JXtBiPb3pmSH6azFIc1t2qO7qLPvEBJ9KDNXP
         WZLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=3y3gZaJ/Ha6kdyNZ5hk98u8kR3Y8+LOji/csrkrQ/f0=;
        b=I9jxn3x6C0kSAu6IXbBbSjDnRt9sdcJfRj3MZiYz599602QG7MDTzAs9kt4wfGBGgL
         wPhVZYFiJm+SnOxpSq45pKgwPmj4bJdHPXuotQj2aoW7h/Hf/amFsN6u1q7rrfc3/teK
         xNPXGW6M94mMQM+Sa/ufsOxiuZsznuxcFGkClIMNPTdVccIuBeFnPhmapIWpvsbPtrWH
         8rYhfV7Bbsu/BMEtpW4f4JGg8z4TPF9i7skoM030RGGJ5AmIwaqzkkTmZ/cWLr4uBd4y
         AqpbrjdfSkI77oncWzBVL76BhnbgQqtopitMzAX/YpCwSQFrltRcxrani2nZ13RxFEAo
         dfrg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=Sx4zCI2cHPQRlaBZYtsDdG7oW2ikaJVPLj7RjPYGuPeX3v/cWRCfGEfJBPl/NyyRV3
         KfZKucAoqjVDnX9u4oF7ox/SSIrZGqSxFezPHq8lJARYesEnZNIQG/MHzBvVLiKU+vRv
         xvFwo9fNQIuMconuMmkJv2tEsAXEBkX18xAM6Ggzcd+7BdJ9x34yH7jqCdF7ggl/AgFx
         Cgl+mDkSCyXiu8liXeAjI4IlCqEFkrLed8UUtV92FIxNKEKs1w7IxKvhOTqlO2pdsb7Z
         fAVHn5j3fkkTQt9LKWEvd5XeQXJrOAxBWAIJjl+63CUnymgt1OKgdFMJkIYVKz6WGGp8
         9ujA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=yMNcEt6G8j7Y+zWws9kwbmu2xhbqNjifW1E416epxYTelvXCHxuBzYl10+yoh+MGe3
         42G4IfwDCnNUU/Gy52Y6DfnM95LwsOHASRNpPpDfoczKhlijfxTb9nYJjchK15sD5YOq
         bdJx95i5RlufI0pqQKfBOFyp8ZyGAGHVIULBKrDqXJBcWElbeeXNtFNCajuSGbbPPkoD
         eeTRgmv9feEqqj0t8FKWYLpEhocL0qpDNG6tQjJcjss2HztUWsRHHWuTYdvhLroZA7Jo
         hItO2zyg0+fRuEp3yQBrWJ7zvGPUKha6Ls9lc7j5qEkMJejlCJvwIspTkgy0m+0tPj+Y
         NsoA==
X-Forwarded-Encrypted: i=1; AL+hErEl2Jqfd1POMkb4Ugl2JHg7pVqj/3x2EVQZSnJera+WlVrDPzperB5M4p9YSrG+JZ+MRCUYsdSF2I0KVSkTJQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z81Wf6IRKbnZTHjybO/x8YhLK/71z1wZJjOUcrwIB74atFP0bR6
	IDwf+R73pIedHIXxndSQ7YzOW6UpmHRIErkxRJARNiuwFtDmTVyEGG7JvWPdJC0R1n2XwFZXn2a
	NK082c6Jcv5FfEbF8Zc+hJUQqryj74ZYD2pzZpLun
X-Gm-Gg: AZFdTZexvcshWFE5v7DXXoxqyVGysnM7/+ksNHR/dZ0DkvXTDsRQWEMjRZOgnqVMOfW
	lcdJIsFg7CkzwHE3NywzgwYBiO0ETlTRUTx63w86xG6c/jhRWXFfbU3ccI0zCYymztEtV4OrJhb
	bWxlLwHCUcW7jNwaMN141HmCbDI48GtIM0EXKVnBjke2RUmD8TizYbrgL3tsZZJCwZ1uCQwYdaG
	JynoGce0IYjU2IjllUueY4zS57zEA8oFhJzUcmhHs72Icr41CIvUkOE/wi9pKjc8v3B20FhJSNc
	GPk46Q3EDp6hn1M2sGgDWOI6sE3v1rpBn+2WuQuhKRXC4fp1nJaGUAOEadDq1mLUoJbIfMqo19/
	TWPVt/jUgHE4P7zf0P2AeqWEXt6S6jKB7SEvmGXHE8UqasxY2ZdgVqSrACXCvvnzYOjLz
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com
