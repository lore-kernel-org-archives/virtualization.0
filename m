Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586064;
	b=Nns5jlzxUXsEgieFnzcKk+6CipG5U2Cuk6BEAWZx8nY6Q0YfZ40zpvP5/6kxvqnrcIPS
	 3YlePGUWDdhUCySdb0nyWv5+ucXBO0HXLkVBvo/mbM0q7momNBANDJtDfzlEEI1WERtUU
	 liqBzuAS45LEOU/4ggqkjSis/t4q9HVjeRAt/MZFwqwn272x4r65NcESdriUntnKDtFB9
	 GfwVbq0rRqHBf7v/SYBqx6e3ZALSKcWlrwOAErTOujgetN0MOzOr1nJcCkBKp/hqQOVqn
	 7h3EUcLbePy2wpkJGlmKBAbICHAc0mlJGkBtmzaADEL38NsJcyV1ZowfnxYPEq14Iag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BI6LCKTWMyNnhEJ5nVMeyKQZINau7mWloUr176N+IYU=;
	b=V1NILjDH+bDIFJ0fKFhD0xeQqLNuaD8aTdqVAU6kTkud1m2on9ct+Gp7s+82HmdPEq5C
	 fOrOiMwJFjGNAAs3lh7W6Z7qGP6/XAOBQsTWsd79oJqMCRoi4jW3PXTQPacW1qgpsuHoZ
	 03SZKWENzdfyM19/X6O8e3snGSLPN6+3gZ2K+CnzPIVC+B291bModbe2nzUBrJIH262r8
	 yYm6uwNMXnzQGktHZ0vvNo59h/VKLAfVyGsotXOW/yu3fvYxEPU+Dglg48bMYlXC7uhCe
	 6eE1T1b4TLC3cUBKCFeLAq9P4coLWncn3eRdiWjYXW5h3FG+OnLrPHTbDvlxyQYhNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV+XbZ1f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79091606A68B;
	Fri, 18 Dec 2026 09:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV+XbZ1f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226E51F000DA;
	Fri, 18 Dec 2026 09:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586064;
	bh=BI6LCKTWMyNnhEJ5nVMeyKQZINau7mWloUr176N+IYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QV+XbZ1fN8a+hjN7uLYL/YwUTOU+MYe8JiiouzvtiKM5RLVc6TKKv9oSjDbzYu2B0
	 xkJdSsTCj77w2fbx/sIdtHvF57JtzCZkS/2LinVjlRE/iuj3685W27maLx0xRuhvOm
	 zgC6ZVbn9vAJOYIzb8EnO9Xt2nPMdmmWYahNTzGjBP3YqKslqup2qrwZgiED/lB+Cy
	 xnKuvHja+Zm9hK+CMCMvtI1P4MAYA5wcSf8+wkSoHPymy6KmZN6ivYCDltVTLUp2r+
	 cwVCNhHo8TEowmUnvVCaAxTdOAjAUs6AeAoYTM/mhYpW9kjE4X+K1dZtt114TtiWrt
	 dJAiRgVcwbatw==
Message-ID: <sashiko-outbox-277175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>
Cc: linux-pci@vger.kernel.org, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:43 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 2, 3, and 5: no issues found.
- Patch 1 ("PCI: Report inaccessible devices during state restor..."): 1
  potential issue (1 Low)
- Patch 4 ("cxl/pci: Skip HDM decoder checks on PCI state restor..."): 1
  potential issue (1 Medium)
- Patch 6 ("scsi: hisi_sas: Handle PCI state restoration failure..."): 1
  potential issue (1 High)
- Patch 7 ("accel/qaic: Skip MHI restart on PCI state restoratio..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 4, 6,
and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com
